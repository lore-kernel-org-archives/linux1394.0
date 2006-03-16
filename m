Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<4416B19F.7040601@s5r6.in-berlin.de>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <4416B19F.7040601@s5r6.in-berlin.de>
Message-ID: <m3mzfq8uze.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 16 03:57:05 2006
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

stefanr@s5r6.in-berlin.de (Stefan Richter) writes:
> I wonder why we did not get any other report of this kind before, at
> least not for iPods. Could this be a regression with later Linux
> versions? Post 2.6.12 or post 2.6.13 perhaps? Would you be willing to
> test 2.6.12 for us?

Alright tested 2.6.12 and 2.6.13 on my laptop and it's a no go because udev
doesn't even start (complains the kernel is too old for this version of
udev) so everything is messed up. I'll try on the sparc...
=20
--=20
Mathieu Chouquet-Stringer                     mchouque@optonline.net
    "Le disparu, si l'on v=E9n=E8re sa m=E9moire, est plus pr=E9sent et
                 plus puissant que le vivant".
           -- Antoine de Saint-Exup=E9ry, Citadelle --



