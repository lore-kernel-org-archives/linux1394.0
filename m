Subject: Re: Enclosure with 2 IDE drives - only one seen
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030414202921.84939.qmail@web13403.mail.yahoo.com>
References: <20030414202921.84939.qmail@web13403.mail.yahoo.com>
Message-Id: <1050354371.16155.14.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 14 14:08:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Todd I <todd_i@yahoo.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-04-14 at 16:29, Todd I wrote:
> Here is the output with -DROM1394_DEBUG.

> Node 1: 
> -------------------------------------------------
> bus info block length = 4
> bus id = 0x31333934
> bus options:
>     isochronous resource manager capable: 0
>     cycle master capable                : 0
>     isochronous capable                 : 0
>     bus manager capable                 : 0
>     cycle master clock accuracy         : 255 ppm
>     maximum asynchronous record size    : 64 bytes
> GUID: 0x0030e001ee01cc12
> rom1394_1 debug: directory has 6 entries
> 
> rom1394_1 debug: key/value: 0000000c/000083c0
> 
> rom1394_1 debug: key/value: 00000003/000030e0
> 
> rom1394_1 debug: key/value: 00000081/00000014
> 
> rom1394_1 debug: reading textual leaf: 0x0000fffff0000470
> 
> rom1394_1 debug: textual leaf length: 28 (0x0000001C) 00096b42
> 426b0900
> 
> rom1394_1 debug: textual leaf is: (Wise Advanced Co., Ltd. )
> 
> rom1394_1 debug: key/value: 00000004/0000f911
> 
> rom1394_1 debug: key/value: 00000081/0000001c
> 
> rom1394_1 debug: reading textual leaf: 0x0000fffff0000498
> 
> rom1394_1 debug: textual leaf length: 12 (0x0000000C) 0005972d
> 2d970500
> 
> rom1394_1 debug: textual leaf is: (FWIDE   )
> 
> rom1394_1 debug: key/value: 000000d1/00000001

This is the beginning of the unit directory.

> 
> rom1394_1 debug: directory has 15 entries
> 
> rom1394_1 debug: key/value: 00000012/0000609e

spec id for SBP-2

> rom1394_1 debug: key/value: 00000013/00010483

sw version for SBP-2

> rom1394_1 debug: key/value: 0000003c/00000131
> 
> rom1394_1 debug: key/value: 00000054/0000c000
> 
> rom1394_1 debug: key/value: 0000003a/00003c08
> 
> rom1394_1 debug: key/value: 00000038/0000609e
> 
> rom1394_1 debug: key/value: 00000039/000104d8
> 
> rom1394_1 debug: key/value: 0000003b/00000000
> 
> rom1394_1 debug: key/value: 0000003d/00000003
> 
> rom1394_1 debug: key/value: 00000014/004e0000
> 
> rom1394_1 debug: key/value: 00000017/00000001
> 
> rom1394_1 debug: key/value: 00000081/00000014
> 
> rom1394_1 debug: reading textual leaf: 0x0000fffff00004b0
> 
> rom1394_1 debug: textual leaf length: 36 (0x00000024) 000b20d5
> d5200b00
> 
> rom1394_1 debug: textual leaf is: (Wise Advanced IDE Devices LUN 0 )
> 
> rom1394_1 debug: key/value: 00000014/004e0001
> 
> rom1394_1 debug: key/value: 00000017/00000000
> 
> rom1394_1 debug: key/value: 00000081/0000001d
> 
> rom1394_1 debug: reading textual leaf: 0x0000fffff00004e0
> 
> rom1394_1 debug: textual leaf length: 36 (0x00000024) 000b3a51
> 513a0b00
> 
> rom1394_1 debug: textual leaf is: (Wise Advanced IDE Devices LUN   )

I see a repeating pattern of keys 0x14, 0x17, 0x81. The key we use in
the sbp2 module for a LUN (sub)directory is 0xd4. Perhaps 0x14 is
another identifier for a LUN but is not a LUN directory. Yes, according
to the spec, it is, but there are some fields in that directory entry I
do not fully understand the implications of. Unfortunately, the code
modification to handle this case is not trivial, and I am not confident
at making the changes without being able to test it especially as it
involved kernel dynamic memory allocation.

If you or anyone else confident or able to test this is brave, I point
you to nodemgr_process_unit_directory() in nodemgr.c.

+-DRD-+
 





