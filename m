Message-Id: <200502251021.j1PALDw12575@netlx010.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: About speed of 800M card
MIME-Version: 1.0
In-Reply-To: <000001c519d9$cd6bf850$52ed849e@yy1945>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 25 02:28:33 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'Y. Yu'" <yongyu.ee@polyu.edu.hk>, linux1394-devel@lists.sourceforge.net

=20
How do you measure the speed? Because 400M1394 card has a cycle time of
125us (maybe also true for 800M card), so you can transfer in one time large
amount of data (as maximum as 4096bits per iso packet, 2048bits per asyn
packet), but not at a higher rate than 8Khz. And as I experienced with 400M
card, when you dont transfer data in one cycle, the DMA controller will go
to sleep. And it may take you extra cycles of time to wake it up.=20=20=20=
=20

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net=20
> [mailto:linux1394-devel-admin@lists.sourceforge.net] On=20
> Behalf Of Y. Yu
> Sent: Wednesday, February 23, 2005 7:59 PM
> To: linux1394-devel@lists.sourceforge.net
> Subject: About speed of 800M card
>=20
> Hi,All:
>=20
>    Did anybody evaluate the 800M 1394 card speed? I found=20
> using raw1394 interface in single thread the 800M card can=20
> only sustain a speed less than 300Mbit/s. Comparing to Under=20
> Windows, using TCP/IP over 1394, also single thread, the same=20
> card can sustain a speed around 600Mbit/s.
>    Although I can improve the overall performance of Linux=20
> 1394 by using multiple threads, why using single thread under=20
> Windows get much better performance than using single thread=20
> under Linux? Is that because the TCP/IP layer of windows=20
> employs some optimization mechanisms inside (such as using=20
> multi-thread)?=20
> Hope someone can help about the question, thanks in advance!
>=20
> Jeremy
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide Read honest &=20
> candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_ide95&alloc_id=14396&opLk
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20




