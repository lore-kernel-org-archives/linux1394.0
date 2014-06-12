Date: Thu, 12 Jun 2014 22:52:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: LibRaw1394 strange behaviour
Message-ID: <20140612225252.2c6877b0@kant>
In-Reply-To: <20140612204124.00f7b469@kant>
References: <2449171402585117@web14h.yandex.ru>
	<CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
	<20140612204124.00f7b469@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JvQsNGA0LjQvtC90L7QsiDQlNCw0L3QuNC40Ls=?= <lariondan@yandex.ru>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Jun 12 Stefan Richter wrote:
> the libraw1394 documentation seems to fail to mention
> in what byte order the raw1394_{get,update}_config_rom API's buffers are.
> I need to look up the old raw1394 kernel driver implementation in order to
> find out.

The old kernel sources are hard to read, but I tend to think that
raw1394_{get,update}_config_rom passed big endian data between application
program and kernel.

Additionally, Oracle Endpoint, which is an application program which
calls raw1394_{get,update}_config_rom, obviously converts CPU endian
quadlets to big endian, then passes them to raw1394_update_config_rom:
https://oss.oracle.com/viewvc/endpoint/trunk/libsbp2/sbp2configrom.c?view=markup
(This source code uses GUINT32_FROM_BE where it actually should use
GUINT32_TO_BE.  The constants 0xd1000008, 0x81000003, and so on are of
course CPU endian, and passing them through GUINT32_FROM_BE results in big
endian quadlets.)

Likewise, the librom1394 code (part of the libavc1394 code) which deals
with manipulation of the local node's Configuration ROM also obviously
gets/puts big endian data from/to raw1394_{get,update}_config_rom.

I made a naive attempt to boot kernel 2.6.36 on one of my PCs in order to
see how testlibraw behaves on top of raw1394.  Alas, udev on this PC is
too new for this kernel.

So it looks like libraw1394's fw.c::fw_get_config_rom is defective; it
gets CPU endian data from the kernel and should convert it to big endian
before returning to the client program.  Anybody correct me if I'm wrong.
-- 
Stefan Richter
-=====-====- -==- -==--
http://arcgraph.de/sr/



