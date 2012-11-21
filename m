MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <50ACC7CA.5090201@gmx.de>
References: <20121120060650.24247.31206.reportbug@data.intern.smurf.noris.de>
	<50ACC7CA.5090201@gmx.de>
Date: Wed, 21 Nov 2012 09:34:56 -0800
Message-ID: <CABBVo1moaSHtE6k962pXRm9q2+BSYWTgyJRa9LhyF0xvyOHJ3w@mail.gmail.com>
Subject: Fwd: Bug#693770: dvgrab: Does no longer work
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

WTF? It's been working for about 4 years now! I already replied to the
bug that it does work.

---------- Forwarded message ----------
From: Erik Schanze (Debian) <schanzi_@gmx.de>
Date: Wed, Nov 21, 2012 at 4:23 AM
Subject: Re: Bug#693770: dvgrab: Does no longer work
To: ddennedy@users.sourceforge.net
Cc: 693770-submitter@bugs.debian.org, 693770@bugs.debian.org,
693770-forwarded@bugs.debian.org


Hi Dan,

[Please keep at least 693770-forwarded@bugs.debian.org in CC.]

I'm the Debian Maintainer for dvgrab.
I have received a bugreport for it.
Since ieee1394 driver was removed from Linux 2.6.37 it
is not possible to use dvgrab any more.

Unfortunately there is no new version since 2010.

Are there plans to port dvgrab to new FireWire stack?

Thank you in advance,

Erik



Am 20.11.2012 07:06, schrieb Matthias Urlichs:
> Package: dvgrab
> Severity: grave
> Justification: renders package unusable
>
> Linux 2.6.37 removed the ieee1394 driver.
> dvgrab does not work with the new firewire subsystem.
> It's therefore 100% useless and should be removed.
>
> -- System Information:
> Debian Release: wheezy/sid
>   APT prefers testing
>   APT policy: (700, 'testing'), (650, 'unstable'), (600, 'stable'), (550,=
 'experimental')
> Architecture: amd64 (x86_64)
>
> Kernel: Linux 3.6-trunk-amd64 (SMP w/2 CPU cores)
> Locale: LANG=3Den_US.UTF-8, LC_CTYPE=3Dde_DE.UTF-8 (charmap=3DUTF-8) (ign=
ored: LC_ALL set to en_US.UTF-8)
> Shell: /bin/sh linked to /bin/dash
>



Freundlich gr=FC=DFend,

Erik



--=20
+-DRD-+



