From: Philippe =?ISO-8859-15?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
 hard freeze ( lockup on CPU0)
Message-Id: <20030417003031.2b603167.philippe.gramoulle@mmania.com>
In-Reply-To: <1050514375.589.1843.camel@stevek>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org>
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
	<1050514375.589.1843.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 15:31:15 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Ben Collins <bcollins@debian.org>, Andrew Morton <akpm@digeo.com>, linux-kernel@vger.kernel.org, Greg KH <greg@kroah.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hello,

On 16 Apr 2003 10:32:54 -0700
Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:

  | On Wed, 2003-04-16 at 09:45, Philippe Gramoull=E9 wrote:
  | >=20
  | > # dmesg
  | > oot is not IRM capable, resetting...
  | > ieee1394: Remote root is not IRM capable, resetting...
  | > ieee1394: Remote root is not IRM capable, resetting...
  | > ieee1394: Remote root is not IRM capable, resetting...
  | > [message repeated 178 times and as long as the DV Camcorder in turned=
 on]
  |=20
  | I realize this isn't the problem you're really concerned about, but the
  | above may happen if you are using a version of the 1394 code off the
  | linux-2.4 branch prior to the patch I sent to the list Monday that Ben
  | recently applied.  (You should be able to get around this without
  | downloading the latest code and recompiling by setting attempt_root=3D1
  | when insmodding ohci1394.

Thanks for the tip. Anyway, for me 2.4 is no problem. Looking through the a=
rchives i saw that checking not the latest
code worked for me(tm) but this was some time ago and things may have chang=
ed ( i.e latest 2.4
code works as expected)

For 2.5, the thing is i remember being able to successfully use my DV Camco=
rder=20
Canon Optura 200MC ( MVX2i in Europe) with IEEE1394 , around 2.5.59 IIRC.

Since then, i only got these "reset storms" versions over versions. Not tha=
t i complain about
but it's just that i hope that reporting bugs will be helpful to IEEE1394 d=
evelopers, because
if it worked once,  then i don't see why i wouldn't work either with newer =
versions 8)

The goal for me is to switch asap to 2.5 as i see much improvements in my d=
ay to day
desktop use.

Thanks,

Philippe



