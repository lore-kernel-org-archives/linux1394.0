Message-Id: <200407311319.i6VDJT0Q031986@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: generic bandwidth restriction?
In-Reply-To: <1241352715.20040729192147@php-site.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 31 06:20:02 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: matthias@php-site.de

On 29 Jul, Matthias H=E4nel wrote:
> If you only see
> the packages on the bus, it's like asynchronous transfer is restricted
> to  the  isochronous  bandwidth. The reason is obvious because the gap
> count  63  is  beyond  the  125=B5s  cycle  but the stack forces to send
> packages in the defined cycle. That's what I saw on the bus and in the
> code  (ieee1394core.c where the response packages are chained into the
> package list). Is this behavior right? I don't think so, the IEEE 1394
> spec says to wait until the gap count is reached.

I am by no means familiar with package handling by the Linux
drivers. But I very much doubt that the drivers impose timing on
outgoing asynchronous packets. I suppose the link and PHY chip
just takes what is stuffed in and sends out as soon as it gets
arbitration granted, packet for packet (and accepts any incoming
packets as fast and as many as memory access allows).

Let's see how fast async transmissions can really go at S400,
assuming they are write requests with maximum payload send from A
to B and answered by write responses from B to A. I will use mean
values of 1394-1995 timing constants. Hopefully there are not too
many errors in my following calculation.

GC =3D gap count =3D 63 by default
BR =3D base bit rate =3D 98.3 Mb/s

- arbitration reset gap detection time:
(52+GC*32)/BR =3D 21.0=B5s

- asynchronous arbitration by node A:
GC*4/BR + signal TX_REQUEST to parent nodes + get TX_GRANT
signalled from parent nodes... > 2.6=B5s? (It depends on bus size
and PHY characteristics how long async arbitration actually
takes. I suppose the time required for TX_REQUEST/GRANT
signalling is neglectible in the following calculation. BTW, the
1394a-2000 spec provides formulas that subsume gap detection
times and arbitration delay time.)

- data prefix, write request packet, data end (from A):
0.10=B5s + (24+2048)*8bit/(4*BR) + 0.25=B5s =3D 42.5=B5s

- acknowledge gap:
0.05=B5s

- data prefix, ack packet, data end (from B):
0.10=B5s + 8bit/(4*BR) + 0.25=B5s =3D 0.4=B5s

- subaction gap detection time:
(28+GC*16)/BR =3D 10.5=B5s

- arbitration by node B:
> 2.6=B5s?

- data prefix, write response packet, data end (from B):
0.10=B5s + 16*8bit/(4*BR) + 0.25=B5s =3D 0.7=B5s

- acknowledge gap:
0.05=B5s

- data prefix, ack packet, data end (from A):
0.4=B5s

...and after that, the next fairness interval begins with an
arbitration reset gap. So we have 2048 Bytes payload transmitted
during one fairness interval, which takes
21.0 + 2.6? + 42.5 + 0.05 + 0.4 + 10.5 + 2.6? + 0.7 + 0.05 + 0.4
~=3D 81=B5s. That means 2048/81 ~=3D 25 MByte/s.

This was valid for "split transactions". If node B puts its
response already in the acp packet instead of a separate response
packet, we have "unified transactions" which take
21.0 + 2.6? + 42.5 + 0.05 + 0.4 ~=3D 67=B5s, meaning 31 MByte/s.

Unified transactions are not possible for read transactions. Read
transactions are either split transactions or "concatenated
transactions", meaning that the responding node does not
arbitrate befor read response but packs the response packet
immediately after the ack after the read request. Thus,
transmission of 2048 Bytes via concatenated read transactions
take 21.0 + 2.6? + 0.8 + 0.05 + 0.4 + 42.5 + 0.05 +
0.4 ~=3D 68=B5s (~30 MByte/s).

Now if there is a cycle master present, there is a cycle start
packet broadcast about every 125=B5s. The cycle master uses
priority arbitration to win the bus for the cycle start packet. A
subaction gap follows between cycle start packet and async
packets, if there is no isochronous traffic. This consumes
2.6 + 0.8 + 10.5 ~=3D 14=B5s (at every 125=B5s in average). This means
that only 111=B5s of 125=B5s are available for regular traffic.

Unified write transactions are therefore slowed down from 31
MByte/s to about 2048/67 * 111/125 =3D 27 MByte/s.

Now lets exercise this with gap count =3D 5 (suggested by
1394a-2000 for most situations with one cable hop; 1394-1995 even
states a gap count of 1 for 1 cable hop).

- arb reset gap detection:      2.2=B5s
- arb delay + arb signalling:   0.2=B5s + ?
- write request from A:        42.5=B5s
- ack gap:                      0.05=B5s
- ack including write response: 0.4=B5s
This are 45.4=B5s, giving us 45 MByte/s.

Now we add the cycle master, still with gap count =3D 5:

- arb delay:                    0.2=B5s
- cycle start packet:           0.8=B5s
- subaction gap detection:      1.1=B5s
So the cycle master consumes 2.1=B5s in intervals of 125=B5s average.
The unified write transactions are thus slowed down to about
2048/45.4 * 122.9/125 =3D 44 MByte/s.

Now if I take my fastest SBP2 device I have and measure raw read
performance by hdparm I get
~23 MByte/s with gap count =3D 63,
~35 MByte/s with gap count =3D 5,
~45 MByte/s with the same hdd attached to an onboard IDE channel.
The disk is a 5400rpm 300GB disk, the SBP2 bridge is a TSB42AA9A.
SBP2 "read" operations are asynchronous write transactions from
the target (i.e. disk) to the initiator (i.e. PC). The results by
hdparm include of course SBP2 protocol overhead and further
throughput lowering effects at target and initiator, especially
hdd performance, and are thus always considerably smaller than
async write throughput on the 1394 bus.

So the hdparm measurement alone is prove that there is no
restriction of asynchronous traffic to 32 MByte/s, as was
suspected in the start of this thread.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- -=3D=3D=3D =3D=3D=3D=3D-
http://arcgraph.de/sr/




