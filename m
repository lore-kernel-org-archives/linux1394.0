Date: Fri, 4 May 2007 01:54:43 -0400
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [git pull] New firewire stack
Message-Id: <20070504015443.43fd4544.billfink@mindspring.com>
In-Reply-To: <463A1CD3.2060200@redhat.com>
References: <200705030004.l4304l8h012587@turbo.physics.adelaide.edu.au>
	<46399BDE.4040605@s5r6.in-berlin.de>
	<20070503114854.GA12731@suse.de>
	<4639E3FC.8060107@s5r6.in-berlin.de>
	<20070503163442.GK3531@stusta.de> <463A1CD3.2060200@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Woithe <jwoithe@localhost>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Olaf Hering <olh@suse.de>, akpm@linux-foundation.org, Jonathan, torvalds@linux-foundation.org, Adrian Bunk <bunk@stusta.de>

On Thu, 03 May 2007, Kristian H=F8gsberg wrote:

> Adrian Bunk wrote:
> >> | An advantage of changing the names is that they are now prefixed.
> >>
> >> Is the opportunity to clean up module names compelling enough, vs. (the
> >> wish for) minimized trouble with scripts which refer to module names?
> >> ...
> >=20
> > How big is the trouble actually?
>=20
> Exactly.  In Fedora we've just added a fw-sbp2 case to mkinitrd, it's onl=
y a=20
> couple of lines of extra shell code:
>=20
>      elif [ "$modName" =3D "fw-sbp2" ]; then
>          findmodule fw-core
>          findmodule fw-ohci
>          modName=3D"fw-sbp2"
>=20
> and that's the extent of the changes.  The sbp2 case for the old drivers =
is=20
> still in there and in the end mkinitrd works with either stack.
>=20
> Kristian

I also think both stacks should be provided in the mainline kernel,
preferably in their own separate directories.  I still need the old
stack for dv1394, which isn't available in the new stack.  But if
the new stack is also there, I might be motivated for example to try
out the new sbp2 module, to see how well it works and how it compares
in performance to the old sbp2 module.  If it's not there, I'm probably
not going to go out of my way to download it from the net, since my
existing setup is working just fine for me.

						-Bill



