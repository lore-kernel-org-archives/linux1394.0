Message-Id: <200407311519.i6VFJT0Q008700@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: generic bandwidth restriction?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 31 08:20:05 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: matthias@php-site.de

On 31 Jul, I wrote:
> On 29 Jul, Matthias H=E4nel wrote:
>> If you only see
>> the packages on the bus, it's like asynchronous transfer is restricted
>> to  the  isochronous  bandwidth. The reason is obvious because the gap
>> count  63  is  beyond  the  125=B5s  cycle  but the stack forces to send
>> packages in the defined cycle. That's what I saw on the bus and in the
>> code  (ieee1394core.c where the response packages are chained into the
>> package list). Is this behavior right? I don't think so, the IEEE 1394
>> spec says to wait until the gap count is reached.

[...]

> Now if I take my fastest SBP2 device I have and measure raw read
> performance by hdparm I get
> ~23 MByte/s with gap count =3D 63,
> ~35 MByte/s with gap count =3D 5,
> ~45 MByte/s with the same hdd attached to an onboard IDE channel.
> The disk is a 5400rpm 300GB disk, the SBP2 bridge is a TSB42AA9A.
[...]

Of course, reading from a disk involves only payload sent from
the disk's node to the PC's node. Therefore it is still not
conclusive about how the Linux stack schedules async packets.
(It is actually supposed to not schedule them at all but simply
to enqeue them. As I said, I don't have a clue about the
implementation and I'm too lazy to research the code right now.)

So I took also measurements of write operations to the
aforementioned disk. Alas the disk is completely occupied by a
reiserfs filesystem, so I cannot perform raw writes, only writes
to the filesystem. Here is what bonnie++ finds out:
20.6 MByte/s block write vs. 18.9 MByte/s block read @ GC=3D63,
25.2 MByte/s block write vs. 24.2 MByte/s block read @ GC=3D5,
32.4 MByte/s block write vs. 30.2 MByte/s block read @ internal
IDE channel.

So, this is no prove that the Linux 1394 stack is capable of
sending more than 32 MByte/s asynchronously. But it is at least a
hint that the stack does so, since block writes to the filesystem
are faster than block reads from the filesystem, and raw reads
are 35 MByte/s fast. I.e. raw writing is *probably* similarly
fast as raw reading, thus sending of payload is probably
similarly fast as reception of payload.

[BTW, I also measured 20% performance bonus by gap count
optimization, using the bonnie++ block IO benchmark on a VFAT
formatted 2.5" SBP2 disk, compared to the 25% bonus seen above
with the 3.5" reiserfs disk. Furthermore I once experimented with
arbitrarily lowered payload per packet. Lower payload per packet
means of course more arbitration overhead per payload. Several
Cardbus OHCI cards allow a payload of only 1024 bytes. Such
systems are more affected by gap count optimization. Alas I do
not remember the outcome of my measurements. Mixed buses with
1394b S800 PHYs and 1394(a) PHYs are also considerably affected
by the gap count because the gaps do not scale with PHY speeds.
Pure 1394b S800 buses are not affected by the gap count at all
because of a new 1394b arbitration scheme.]
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- -=3D=3D=3D =3D=3D=3D=3D=3D
http://arcgraph.de/sr/




