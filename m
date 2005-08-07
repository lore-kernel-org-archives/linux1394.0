Message-ID: <42F5EE72.8010802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: broken module aliases in amdtp, dv1394, raw1394, video1394
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug  7 04:21:37 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Sergey Vlasov <vsu@altlinux.org>

Several month ago, Sergey Vlasov reported this bug:
http://bugzilla.kernel.org/show_bug.cgi?id=3966
> $ grep MODULE_ALIAS_CHARDEV drivers/ieee1394/*.c
> drivers/ieee1394/amdtp.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> IEEE1394_MINOR_BLOCK_AMDTP * 16);
> drivers/ieee1394/dv1394.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> IEEE1394_MINOR_BLOCK_DV1394 * 16);
> drivers/ieee1394/raw1394.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> IEEE1394_MINOR_BLOCK_RAW1394 * 16);
> drivers/ieee1394/video1394.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> IEEE1394_MINOR_BLOCK_VIDEO1394 * 16);
> 
> These lines produce broken entries in the module info (like
> "alias=char-major-171-3 * 16"), which depmod then carries to the modules.alias
> file. Currently depmod and modprobe do not complain about this brokenness.

__stringify() does not evaluate the expression, at least not with
gcc 3.4. And more than one minor number can be valid anyway.

What is the solution? Replace MODULE_ALIAS_CHARDEV by multiple
MODULE_ALIAS with fixed strings? If yes, the series of MODULE_ALIASes
should be predifined at the same place as IEEE1394_MINOR_BLOCK_...,
i.e. in ieee1394_core.h.

Or can we drop these aliases altogether?
-- 
Stefan Richter
-=====-=-=-= =--- --===
http://arcgraph.de/sr/



