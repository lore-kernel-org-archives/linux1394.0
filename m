Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030417003031.2b603167.philippe.gramoulle@mmania.com>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org>
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
	<1050514375.589.1843.camel@stevek> 
	<20030417003031.2b603167.philippe.gramoulle@mmania.com>
Message-Id: <1050536111.1899.2246.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 16:36:03 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Cc: Ben Collins <bcollins@debian.org>, Andrew Morton <akpm@digeo.com>, linux-kernel@vger.kernel.org, Greg KH <greg@kroah.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-04-16 at 15:30, Philippe Gramoull=E9 wrote:
>=20
> Hello,
>=20
> On 16 Apr 2003 10:32:54 -0700
> Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:
>=20
>   | On Wed, 2003-04-16 at 09:45, Philippe Gramoull=E9 wrote:
>   | >=20
>   | > # dmesg
>   | > oot is not IRM capable, resetting...
>   | > ieee1394: Remote root is not IRM capable, resetting...
>   | > ieee1394: Remote root is not IRM capable, resetting...
>   | > ieee1394: Remote root is not IRM capable, resetting...
>   | > [message repeated 178 times and as long as the DV Camcorder in turn=
ed on]
>   |=20
>   | I realize this isn't the problem you're really concerned about, but t=
he
>   | above may happen if you are using a version of the 1394 code off the
>   | linux-2.4 branch prior to the patch I sent to the list Monday that Ben
>   | recently applied.  (You should be able to get around this without
>   | downloading the latest code and recompiling by setting attempt_root=
=3D1
>   | when insmodding ohci1394.
>=20
> Thanks for the tip. Anyway, for me 2.4 is no problem. Looking through the=
 archives i saw that checking not the latest
> code worked for me(tm) but this was some time ago and things may have cha=
nged ( i.e latest 2.4
> code works as expected)

My bad for not reading the subject line more closely.

>=20
> For 2.5, the thing is i remember being able to successfully use my DV Cam=
corder=20
> Canon Optura 200MC ( MVX2i in Europe) with IEEE1394 , around 2.5.59 IIRC.
>=20
> Since then, i only got these "reset storms" versions over versions. Not t=
hat i complain about
> but it's just that i hope that reporting bugs will be helpful to IEEE1394=
 developers, because
> if it worked once,  then i don't see why i wouldn't work either with newe=
r versions 8)

The code that prints "ieee1394: Remote root is not IRM capable,
resetting..." was added almost 2 months ago to the 1394 SVN trunk, so
its still fairly recent and probably after 2.5.59.  If this message
repeats rapidly under recent 2.5.*, then there is a problem with
initiating a bus reset and forcing the local node to be root.  My
recollection of the 1394 spec is that PHY packet needs to be sent out to
all nodes to clear the their root hold-off bit and the local node sets
its own root hold-off bit.  The OHCI 1394 code doesn't appear to do
anything special to send a PHY packet (it does set the root hold-off bit
in the local PHY chip) and I wonder if that might not be the source of
this problem.  Does anyone, who understands the PHY chip, know if it
automatically sends the appropriate PHY packet when this bit is set?  If
not, we may need to add code to send it.

If anyone can answer the one question I posed above, I'd greatly
appreciate it.

Thanks,
--=20
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




