Date: Wed, 26 Oct 2011 16:53:55 +0200
From: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Subject: Re: jujuutils-0.1 fails to compile
Message-ID: <20111026145355.GT25559@ltw.loris.tv>
References: <CAH0rMsvq-dA_sDO73g6jLbfHjvRCeLxeLTB6=BvQhC-v+n8DOA@mail.gmail.com>
	<CAEwokKHYeAxmZOr1LRaJ-4H652fb5uXUQiC5ZiTDu0T3x9NAcQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAEwokKHYeAxmZOr1LRaJ-4H652fb5uXUQiC5ZiTDu0T3x9NAcQ@mail.gmail.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, Oct 26, 2011 at 11:42:13PM +0900, timecop wrote:

> > Wanted to give this package a try to see if I can diagnose some
> > problems with Juju. However, I can't get it to compile. It fails with
> > the following:
>=20
> > make[1]: *** No rule to make target `crpp', needed by `all-am'. =A0Stop.
> > make[1]: *** Waiting for unfinished jobs....
>=20
> Have you considered  that in all the glory of opensauce, the package
> is probably NOT designed to be compiled in tricky ways like launching
> 200 gcc processes at once?

This is not the reason.

crpp stands for "config-rom prettyprinter", and it's really missing in
the release tarball.

Use the svn checkout of jujuutils instead.


HTH




