Subject: Re: libiec61883 update
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41745E37.7030501@bitplanet.net>
References: <1093658780.8987.11.camel@localhost.localdomain>
	 <20040924085304.0841987e.hvilleneuve@cvds.com>
	 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
	 <20040929001232.2faaf045.hugo@hugovil.com>
	 <20041006004025.50067944.hugo@hugovil.com>
	 <1097128768.3676.8.camel@localhost.localdomain>
	 <20041007084837.6a623d44.hugo@hugovil.com>
	 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
	 <20041017124151.1d30f4d4.hugo@hugovil.com>
	 <1098038977.5116.21.camel@localhost.localdomain>
	 <41745E37.7030501@bitplanet.net>
Message-Id: <1098149275.2547.10.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 18:27:02 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Hugo Villeneuve <hugo@hugovil.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-10-18 at 20:22 -0400, Kristian H=F8gsberg wrote:

> If you're doing a new libraw1394 release, please consider bumping the=20
> release to at least 1.1.0.  The current release tarball version is=20
> 0.10.1 I believe, but the configure.in file says it's 1.0.0 and this is=20
> what's used in the generated pkg-config file and version.c.  Bumping the=
=20
> version like that will probably look odd, but it's the only way to clear=
=20
> up the version mess that's in libraw1394 now.

yes, a new release is very imminent. Thanks for the version suggestion,
I agree. I also need to bump the libtool versions. Hmmm, the signature
change on raw1394_iso_recv_init() is going to break all backwards
compatibility on the interface. I also seem to recall some complaints
about the CFLAGS in configure.ac from a distro packager.=20

Hmm, and what about these symbols declared in version.c? Are they really
used anymore in a pkg-config world? If we keep them, exactly how are the
two versions related; what does it exaclty mean?





