Message-Id: <200502212025.j1LKPQpb026262@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: question about asynchronous transfer
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 21 12:26:03 2005
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Michael Scholles wrote:
> On 21 Feb 2005 at 21:47, alexjoyee wrote:
>>    if a asynchronous device needs to tranfer a packet
>> which workload is 512byte and transfer speed is
>> 100Mbit/s, so the bus bandwidth require 40.96us.

It is a little more than that with packet headers and data prefix/ data
end signalling, acknowledge gap, and acknowledge packet --- and much
more than that if you count the obligatory arbitration gaps (subaction
gap and/or arbitration reset gap, which take 10.5us and 21us
respectively per default).

>> If the remaining bus bandwith of a 125us time frame is
>> 25us. Is the hos controller will allow the device use
>> the 25us bandwith and transfer the remaining data on
>> the next frame OR the host will pass the transfer
>> authority to next device ??

The question is actually, does the local phy arbitrate for bus access in
such a situation, and does the root's phy grant him arbitration? The
answer is yes (if it is a new fairness interval for the local node) and
yes (if no other node wins async arbitration). The logic for
asynchronous arbitration is not influenced by how much time is left in
an iso cycle. After all, you could run an 1394 bus asynchronously
without cycle master.

> 1394 does not check if transmission of an asynchronous packet will be fin=
ished=20
> within the current frame. So, given your example, asynchronous transfer w=
ill=20
> start 100 =B5s after the Cycle Start and the whole packet will be sent. N=
ext=20
> isoch. cycle is delayed by 15.96=B5s.

Michael is right, except that strictly spoken the async transfer starts
after iso transmissions ceded *and* an arbitration gap occurred. Also,
the next iso cycle does not immediately start after the async packet was
transmitted, but only after its acknowledgement, async arbitration by
the cycle master, and transmission of the cycle start packet.

The delay beyond the 125us is of course not a problem, because (a) the
jitter will be recorded in the next cycle start packet so that all phys
are still able to synchronize to a common cycle frequency and (b) the
cycle master will be able to insert shorter cycles as needed to get to
an *average* cycle duration of 125us. This is possible because the cycle
master is root node and uses priority arbitration to send cycle start
packets, thus preempts other async arbitrators. That is, in those
shorter iso cycles, there will be less or no time spent in async
transmissions.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D --=3D- =3D-=3D-=3D
http://arcgraph.de/sr/




