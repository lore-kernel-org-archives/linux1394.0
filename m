Message-Id: <200407290045.i6T0j0C3032182@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: generic bandwidth restriction?
In-Reply-To: <15649.1091028269@www36.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 28 17:47:06 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: martinvseverdingen@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

On 28 Jul, martinvseverdingen@gmx.net wrote:
>> The difference between arbitration reset gap and subaction gap is
>> that the former signals the start of a new round of fair
>> arbitration. A node may send only one async packet per fairness
>> interval.
> Hhm, my nodes send more than a package in one cycle. Otherwise it's
> not possible to reach near maximum load round about 46 Mbyte/s.

Fairness intervals are not related to isochronous cycles in any
way, if you meant that by the term cycle. (The length of a
fairness interval is solely dependent on how many nodes are
contending for how much async bus usage, and on the various gaps
in between.)

There is no way that a node could send more than one async packet
during one fairness interval. --- There is one exception, the
priority arbitration introduced by 1394a. A bus manager may grant
nodes the right to send more packets in the same interval by
means of priority arbitration. This has several obvious effects:
One node may get a bigger share of async bandwith than other
nodes; fairness intervals may become longer; more subaction gaps
and less arbitration gaps may occur during transmission of the
same overall amount of data.

>> Aside from the traffic explained above, the cycle master (if
>> there is one) broadcasts a cycle start packet about every 125=B5s.
...
> Yes, but if I don't have isochronous devices cycle starts aren't=20
> neccessary.

Correct. I think it is quite easily possible to remove the cycle
master functionality from the Linux drivers. If you have any
other cycle master capable node on the bus, there is the question
whether it waits for the bus manager or IRM to switch its cycle
master function on, or whether it starts it on its own.

[lowering gap count]
> This was my solution, cause the Gap was 63 ;)
> Actually, I don't understand this behaviour. I assume it's because of=20
> isochronous transfers are preffered.

No, gap count and isochronous transactions do not influence each
other (except for the neglectible fact that there is at least a
subaction gap before each cycle start packet). Isochronous stream
packets are only separated by a short isochronous gap.

The maximum value of 63 is set automatically after bus
reconfigurations (cable connection/ disconnection, which cause
always a rapid succession of bus resets) in order to ensure that
asynchronous arbitration works even if the maximum allowed
physical bus size is reached (maximum count of intermediate
repeater PHYs, maximum cable lengths). Each repeater (=3D all
devices with more than one plugged connector) and each cable adds
a certain lag of signal propagation that has to be accounted for
during async arbitration. Because of its asynchronous nature and
the need for ack packets, async arbitration needs much longer
gaps than isochronous arbitration.

> Today I realized my windows system now has the same problems.

Why? Windows implements IEEE 1394 bus management, including gap
count optimization. At least the stack in Win98SE does so.

> I talked to some hardware people and they told
> me the TI-OHCI has a flash onboard but it is NOT writeable. So I tried
> to create this PHY package with my busanalyser and I got the expected
> results. Do you have any idea for this strange behaviour? In the past I=20
> always reach the maximum load with my windows ieee1394 driver (witch beha=
ves
> almost like raw1394).

The gap count may only be modified by a PHY packet sent by the
bus manager or (if there is none) by the IRM. Perhaps Windows did
not win the bus manager role. Or you used a different 1394 stack
on Windows that does not implement it.

> You proposed to use 0x00450000 that means a Gap count of 5 for 2 nodes (s=
ee
> Firewire System Architecture pg. 348 ;). Do you have an good algorithm for
> these Gap counts?

The complete algorithm is given in IEEE 1394a. Here is a table
that applies to common hardware:
cable hops:  1  2  3  4  5  6  7  8 ... 15 ... 23
gap count:   5  7  8 10 13 16 18 21 ... 40 ... 62
Smaller values may work too in a controlled environment.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- -=3D=3D=3D =3D=3D=3D-=3D
http://arcgraph.de/sr/




