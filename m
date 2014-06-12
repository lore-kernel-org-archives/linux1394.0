Date: Thu, 12 Jun 2014 20:41:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: LibRaw1394 strange behaviour
Message-ID: <20140612204124.00f7b469@kant>
In-Reply-To: <CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
References: <2449171402585117@web14h.yandex.ru>
	<CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JvQsNGA0LjQvtC90L7QsiDQlNCw0L3QuNC40Ls=?= <lariondan@yandex.ru>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Jun 12 Dan Dennedy wrote:
> It has been a while since I worked on libraw1394. We should include
> linux1394-devel mailing list. Has anyone else on the list run into this or
> have any comment about it?
>=20
>=20
> On Thu, Jun 12, 2014 at 7:58 AM, =D0=9B=D0=B0=D1=80=D0=B8=D0=BE=D0=BD=D0=
=BE=D0=B2 =D0=94=D0=B0=D0=BD=D0=B8=D0=B8=D0=BB <lariondan@yandex.ru>
> wrote:
>=20
> > Dear Dan,
> >
> > I've noticed a strange instruction in LibRaw1394 v2.1.0, which leads to
> > unexpected behaviour:
> >
> > for (i =3D 0; i < length / 4; i++)
> >         buffer[i] =3D cpu_to_be32(rom[offset + i]);
> >
> > It is in file fw.c, line 1400.
> > First of all, rom seems to be in BE at this point,

No, it is CPU-endian at this point.  It comes from the kernel's
CONFIGURATION ROM cache via FW_CDEV_IOC_GET_INFO.  I am noticing that the
authors and maintainers of the kernel ABI forgot to document the
endianess of the fw_cdev_get_info.rom buffer.

> > so it would be logical
> > to call be32_to_cpu instead (even though these two functions are identi=
cal).
> > But the main thing is that it is not needed here at all. This swap leads
> > to an unexpected situation when ROMs got with raw1394_read and
> > raw1394_get_config_rom differ from each other, even though they should =
me
> > identical.

raw1394_read is part of the libraw1394 APIs that deal with asynchronous
read/ write/ lock requests.  All of the respective API calls treat packet
payload buffers as 1394 endian, i.e. big endian.  Unfortunately, this is
not documented anywhere either, except at raw1394_start_async_send.

raw1394_get_config_rom on the other hand is one half of the old API which
deals with manipulating the local node's CONFIGURATION ROM, i.e. the
raw1394_{get,update}_config_rom API.  The update part of this API has
never been implemented in the "Juju" backend of libraw1394, because
support for this has never been implemented in the firewire-core kernel
driver.  And it never will be.

Unfortunately again, the libraw1394 documentation seems to fail to mention
in what byte order the raw1394_{get,update}_config_rom API's buffers are.
I need to look up the old raw1394 kernel driver implementation in order to
find out.

> > It also leads to strange results such as 0x34393331 instead of 0x313339=
34
> > in bus ID register, invalid GUIDs and so on.

raw1394_read works correctly in the sense that it still works like it
worked ten years ago.  (Except that it works dramatically faster within
the CONFIGURATION ROM address range since libraw1394 v2.0.8, due to putting
the kernel cache to good use.)

I am not sure right now whether raw1394_get_config_rom works correctly.
Maybe we got a regression relative to the backend to the old raw1394
kernel ABI there.  I'll check.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D--
http://arcgraph.de/sr/



