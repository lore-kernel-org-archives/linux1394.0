Date: Sat, 14 Jun 2014 10:43:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: LibRaw1394 strange behaviour
Message-ID: <20140614104304.1d885b9c@kant>
In-Reply-To: <7570091402657135@web2h.yandex.ru>
References: <2449171402585117@web14h.yandex.ru>
	<CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
	<20140612204124.00f7b469@kant> <20140612225252.2c6877b0@kant>
	<7570091402657135@web2h.yandex.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?koi8-r?B?7MHSyc/Oz9cg5MHOycnM?= <lariondan@yandex.ru>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Jun 13 =EC=C1=D2=C9=CF=CE=CF=D7 =E4=C1=CE=C9=C9=CC wrote:
> I just found another error in that sbp2configrom.c file you mentioned.
> It provides raw1394_get_config_rom with ROM_BUF_SIZE as buffer size,
> instead of sizeof(rom).
> This way raw1394_get_config_rom gets 256 (i.e. ROM size in quadlets),
> instead of getting 1024 (i.e. ROM size in bytes).
> I just checked the raw1394_get_config_rom behaviour on my system, and
> it obviously expects buffer size in bytes, not quadlets.
> =9A
> 13.06.2014, 00:52, "Stefan Richter" <stefanr@s5r6.in-berlin.de>:
[...]
> https://oss.oracle.com/viewvc/endpoint/trunk/libsbp2/sbp2configrom.c?view=
=3Dmarkup
[...]

Yes, this looks like a bug.  Nevertheless the code will work most of the
time (on respectively old kernels with raw1394 ABI) because the non-zero
parts of local Configuration ROM usually fit into such a small buffer.

The code furthermore doesn't really analyze the Configuration ROM that it
gets before modification, hence these modifications can easily end up in
an invalid Configuration ROM image.  However, that's all water under the
bridge; the underlying kernel ABI does not exist and never will exist in
firewire-core's character device interface.

Interestingly, libraw1394's own testlibraw contains the very same bug
which you pointed out in Endpoint.  Testlibraw too calls
raw1394_get_config_rom with buffersize in quadlets instead of bytes:
https://git.kernel.org/cgit/libs/ieee1394/libraw1394.git/tree/tools/testlib=
raw.c?id=3Dv2.1.0#n146
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D=3D-
http://arcgraph.de/sr/



