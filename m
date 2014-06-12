Date: Thu, 12 Jun 2014 21:50:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: LibRaw1394 strange behaviour
Message-ID: <20140612215018.74ee0291@kant>
In-Reply-To: <437751402595555@web10j.yandex.ru>
References: <2449171402585117@web14h.yandex.ru>
	<CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
	<437751402595555@web10j.yandex.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?koi8-r?B?7MHSyc/Oz9cg5MHOycnM?= <lariondan@yandex.ru>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Jun 12 =EC=C1=D2=C9=CF=CE=CF=D7 =E4=C1=CE=C9=C9=CC wrote:
> http://sourceforge.net/projects/libraw1394/ seems dead to me (last
> published version is libraw1394-2.0.5.tar.gz dated 2009-12-27, last bug
> report is dated 2010-05-15) and it has a comment from Dave Plater with
> your e-mail.
> This was how I found you, actually.
> http://sourceforge.net/projects/linux1394/ looks even more dead.

These project pages are both dead indeed.  The current libraw1394 project
web site is http://ieee1394.wiki.kernel.org/.

The libraw1394 tarball download site and source repository are hosted at
kernel.org as well.

The malinglist addresses for libraw1394 related topics have not changed;
the sf.net mailinglists are still current.  These are the same
mailinglists that are used for Linux IEEE 1394 kernel driver related
discussions.

I am currently maintaining libraw1394 and am also administrating the
linux1394-*@sf.net mailinglists.  But I am not able to administrate the
two old project sites at sf.net.

> So chances are no one will answer the mailing list.
> =9A
> I have to say one more thing, though. The dc1394 library by Damien
> Douxchamps does not work with Juju driver (which means "on 99% of modern
> Linux systems") through LibRaw.
> Instead, it opens the /dev/fw* nodes directly and calls the ioctls.
> This is why it doesn't suffer from that byte swap and produces correct
> GUIDs etc.

libraw1394 based application programs which read remote or local node's
Configuration ROM through raw1394_read do not suffer from any byte order
issue either.  Try for example gscanbus.

raw1394_get_config_rom has possibly regressed though.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D--
http://arcgraph.de/sr/



