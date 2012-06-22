Date: Fri, 22 Jun 2012 17:15:06 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: suggestion to change 2 things in libraw1394's isochronous
	buffer handling
Message-ID: <20120622171506.5129f9fc@stein>
In-Reply-To: <4FE46EFD.7010408@ladisch.de>
References: <20120622144801.47c9866a@darkhorse> <20120622140723.5e7d18db@stein>
	<4FE46451.4000708@ladisch.de> <20120622165226.3ac8793b@darkhorse>
	<4FE46EFD.7010408@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Igor Kuzmin <parafin@ximea.com>

On Jun 22 Clemens Ladisch wrote:
> Igor Kuzmin wrote:
> > Clemens Ladisch <clemens@ladisch.de> wrote:
> >> The only reasonable reason for rounding to a power of two (instead of
> >> something smaller like the cache line size) is to avoid having packets
> >> that cross a page boundary.  The OHCI driver should handle this
> >> correctly,

Perhaps it didn't do so five years ago.  (Back then, IR was implemented as
OHCI 1.1 dual buffer IR DMA, IOW differed from today's implementation
quite a bit.)

> >> but I know of no driver or application that would use this,
> >> so it's rather untested.
> >
> > Since we use it and so tested it, I can say that it works with new
> > Firewire stack.
>=20
> What I intented to mention is that it's untested with all the stupid
> controllers out there.  OTOH, this is presumable used by many Windows
> drivers, so hardware should get this correct.

>From a superficial glance, it seems that libdc1394's juju backend accepts
buffer sizes that are not powers of 2.
The backend code:
http://libdc1394.git.sourceforge.net/git/gitweb.cgi?p=3Dlibdc1394/libdc1394=
;a=3Dblob;f=3Dlibdc1394/dc1394/juju/capture.c
The mid-layer capture setup code:
http://libdc1394.git.sourceforge.net/git/gitweb.cgi?p=3Dlibdc1394/libdc1394=
;a=3Dblob;f=3Dlibdc1394/dc1394/internal.c

Hmm, the code more or less looked this way already in 2007 when the backend
was added to libdc1394, so my hypothesis above that the kernel needed page
alignment at that time appears to be wrong.

Anyway; I guess I get the pending libraw1394 v2.1.0 out of the door in
the next few days, add these two functional changes, and release a v2.1.1
with this and any other smaller changes that might come in rather sooner
than later.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D=3D- =3D-=3D=3D-
http://arcgraph.de/sr/



