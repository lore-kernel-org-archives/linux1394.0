Message-ID: <418D7683.206@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Question about service period
References: <20041104081046.17961.qmail@web17508.mail.tpe.yahoo.com>
In-Reply-To: <20041104081046.17961.qmail@web17508.mail.tpe.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  6 17:19:28 2004
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

alexjoyee wrote:
>  (1) What is service period of the 1394 Isochronous
>  devices?? Do the ISO-devices need to be service every
>   frame or it can be served with other period???=20=20=20=20

Do you mean isochronous reception? Or transmission?

AFAIU it is the programmer's choice of a buffer size. I.e. use a bigger=20
buffer for less interrupts to service but with the drawback of higher=20
latency. Or the other way around: smaller buffer, lower latency, more=20
interrupts. (I never programmed iso transmit/receive myself so I cannot=20
be more specific.)

Maybe a look into the OHCI spec would also help a bit.

>  (2) If a device would like to transfer data to the
>   other node. If the transfer speed of a segment of
>  cable in path between the source and destination is
>   lower than the devices requirement.

A phy with e.g. maximum speed S200 would of course discard all packets=20
of speed S400. When chosing the spee for a packet, the sending node has=20
therefore to take into account
- the phy speeds of all nodes between itself and the receiver,
- the phy speed of the receiver,
- the link speed of the receiver.
Phy speeds are announced during bus initialization by selfID packets.

A bus manager (a node with special capabilities) collects all selfIDs=20
and computes a speed map. The map is a matrix of maximum speeds possible=20
between any two nodes. All nodes may access this speed map in unit=20
registers of an active bus manager. Windows and MacOS PCs may act as bus=20
manager, Linux does not. However Linux' ieee1394 driver maintains its=20
own speed map. I do not know if local user programs can access this map.

 >  How does a atbitrator to do bandwidth reservation ??

Another special node, the isochronous resource manager (IRM), maintains=20
a CHANNELS_AVAILABLE register and a BANDWITH_AVAILABLE register.=20
Windows, MacOS, and Linux PCs may act as IRM. The following steps are=20
used to access these register for channel and bandwidth reservation:
1. Monitor bus resets.
2. Find the IRM.
3. Check for free channels.
4. Allocate channel(s).
5. Check for free bandwidth.
6. Allocate bandwidth.
7. Monitor subsequent bus resets and re-allocate channels and bandwidth.
8. De-allocate channels and bandwidth.

Step-by-step:

1. Monitor bus resets.
You have to do this in orer to
- collect selfIDs to find the IRM (actually the ieee1394 driver
   collects the seldIDs, I think application programs can get them
   from there) [see also step 2.],
- delay the first allocation of channel(s) and bandwidth for 1000ms
   after a bus reset [see also step 7.].

2. How to find the node ID of the IRM:
Check all selfIDs for set L and C bit. Of these selfIDs, the one with=20
the highest phyID is the node ID of the IRM.

3. How to check for a free a channel number:
CHANNELS_AVAILABLE contains 64 bit, one for each channel. It is split=20
into two quadlets: channels_available_hi for channels 0...31 and=20
channels_available_lo for channels 32...63. Read the register (by=20
quadlet read requests to the IRM) and check whether the according bit
is 1. Then the channel is free.

4. How to allocate a channel:
Do a lock-compare-swap transaction to CHANNELS_AVAILABLE. The request=20
packet contains
- two quadlets with the value previously read from CHANNELS_AVAILABLE,
- two quadlets with the new value to be written to CHANNELS_AVAILABLE
   with the bit(s) of the requested channel(s) set to zero.
If the lock transaction succeeds and two quadlets with the value of
CHANNELS_AVAILABLE from *before* the lock-compare-swap transaction are=20
returned in the lock response, then the channel was granted.

5. How to check for free bandwith:
BANDWIDTH_AVAILABLE contains 32 bits, of which only the lowest 13 bits=20
are used for "bw_remaining", the higher bits are reserved. The number in=20
the lower 13 bits means free "allocation units".
Each allocation unit is the time required to transfer 1 quadlet at a=20
speed of S1600 (20 ns). The maximum possible value is 4915 which is=20
equivalent to about 100 =C2=B5s. This is the maximum time that can be spent=
=20
for isoch traffic during each isochronous cycle of 125 =C2=B5s. The remaini=
ng=20
25 =C2=B5s are reserved for async traffic.

6. How to allocate bandwith:
Calculate the bandwith required for your application, including the=20
whole overhead of isochronous gap (0.04...0.05 =C2=B5s), arbitration (??),
data prefix (0.04...0.16=C2=B5s), isoch packet (64bit + data payload +=20
padding for 32 bit alignment + 32 bit) divided by transmission speed=20
(100...400 Mbit/s), data end (0.24...0.25=C2=B5s).
Note that at most one packet is transmitted per channel during one isoch=20
cycle of 125 =C2=B5s. The data payload of the packet must not be more than=
=20
1024 Bytes at S100, 2048 Bytes at S200, 4096 Bytes at S400.
Convert the time into allocation units =3D required time / 0.02 =C2=B5s.=20
Subtract this value from the previously read "bw_remaining". Check that=20
the remainder is >=3D0.
Do a lock-compare-swap transaction to BANDWIDTH_AVAILABLE The request=20
packet contains
- one quadlet with the value previously read from BANDWIDTH_AVAILABLE,
- one quadlet with the new value to be written to BANDWIDTH_AVAILABLE
   which is lower than the old value.
If the lock transaction succeeds and a quadlet with the value of
BANDWITH_AVAILABLE from *before* the lock-compare-swap transaction is=20
returned in the lock response, then the bandwidth was granted.

7. How to handle subsequent bus resets
You have to monitor for possible bus resets. If a reset occurs, you have=20
to re-allocate your resources within 1000ms after the bus reset. This is=20
why applications that did not possess resources before must delay their=20
first allocation attempts for 1000ms [see step 1.] --- they have to give=20
other applications the chance for re-allocations.
If re-allocation fails, the streaming must be stopped immediately.

8. How to de-allocate resources
De-allocate channel(s) and bandwith by read requests followed by=20
lock-compare-swap requests to the IRM in a similar manner like you=20
allocated channels and bandwidth. (But now you set channel bits back to=20
1 and increase bw_available.)
You should de-allocate resources as soon as you stopped their usage.

That was easy, hu?  ;-)

A question to the library developers: Are there any utility functions in=20
one of the 1394 related libraries that perform the various steps of=20
isoch resource management?

Two general remarks about isoch resource allocation:

- The whole procedure is demanded by IEEE 1394 for "fairness".
   (Actually it is demanded because if applications did not do this,
   the isoch bandwith requirements could not be guaranteed.) However
   as you can see from the procedure, there is nobody who checks
   whether all applications properly allocated resources before they
   use them. I suspect many applications do not follow this procedure
   properly or not at all. Those programs are of course hacks but they
   may work under controlled conditions.

- Different nodes and processes may allocate, re-allocate, de-
   allocate, and actually consume resources. E.g. a program on node
   "A" allocates resources and then tells node "B" to begin streaming.
   I.e. "A" reserves the resources and "B" consumes the resources.

HTH,
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- =3D-=3D=3D --=3D=3D=3D
http://arcgraph.de/sr/




