Subject: Re: How to set ohci gap count on kernel 2.4.19?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <F192DXJ3r2D6lTsvRza00010618@hotmail.com>
References: <F192DXJ3r2D6lTsvRza00010618@hotmail.com>
Message-Id: <1038247122.5309.527.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 10:00:08 2002
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?Q?=EC=9D=B4_=EC=A2=85?= =?UTF-8?Q?=EB=A7=8C?= <lifetogo57@hotmail.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-11-25 at 04:49, =EC=9D=B4 =EC=A2=85=EB=A7=8C wrote:
> Hello. I am a linux1394 newbie.=20
>=20
> I am trying to get best transfer speed between two computers  using=20
> eth1394.

eth1394 is quite experimental still.  More effort is being placed on
getting it to work correctly first.  Performance will come later.

>=20
> I thought firewire's transfer speed is about 400Mbps because of its spec.

400 Mbps is a theoretical speed.  At the S400 speed, the bit rate is
actually slightly less than 400 MHz.  Also, there is overhead for each
packet sent, as well as time used up for arbitration gaps, etc.

>=20
> but I got about 115Mbps speed. :-(
That's actually not too bad with the current eth1394 driver.  My
experience has shown that eth1394 gets about the same bandwidth as 100
Mbps ethernet. There is no way that you'll ever see 400 Mbps on an S400
1394 network.  Not only does the 1394 overhead eat into the 400 Mbps,
but so does the TCP/IP overhead.=20=20

>=20
> I am reading mailing list archieve for solving this problem.
>=20
> I find the lacis's email.
>=20
> http://sourceforge.net/mailarchive/message.php?msg_id=3D658589
>=20
> and good linux1394 digest series
>=20
> http://sourceforge.net/mailarchive/message.php?msg_id=3D658390
> http://sourceforge.net/mailarchive/message.php?msg_id=3D658389
> http://sourceforge.net/mailarchive/message.php?msg_id=3D658386
>=20
> but I think it's on kernel 2.2 :-(
>=20
> and Andreas Bombe's mail
>=20
> http://sourceforge.net/mailarchive/message.php?msg_id=3D658592
>=20
> Automatically setting ohci gap count was developing on ieee1394's bus=20
> manager code.=20=20

Setting the gap count is a function of the bus manager.  The current
Linux 1394 stack does not yet have any bus manager code.  I believe that
it is already listed in the TODO file.

>=20
> Is it right?  Does it finish?
>=20
> but I don't find bus manager code in kernel-2.4.19 source tree.
>=20
> where is bus manager code??=20
>=20
> So I have two question for sloving the problems.
>=20
> 1. Does automatically setting ohci gap count apply to kernel 2.4.19?  ( I=
=20
> think it doesn't)
>=20
> 2. If not , how to set an ohci gap count on 2.4.19?
>=20
> Thank you for reading.
>=20
> Have a nice day!
>=20
>=20
>=20
>=20
>=20
>=20
> _________________________________________________________________
> =EA=B3=A0.. =EA=B0=90.. =EB=8F=84.. =EC=82=AC.. =EB=9E=91.. =EB=A7=8C.. =
=EB=93=A4.. =EA=B8=B0.. MSN =EB=9F=AC=EB=B8=8C  http://www.msn.co.kr/love/
>=20
>=20
>=20
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
--=20
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




