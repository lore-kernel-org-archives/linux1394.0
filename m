From: Andrew Morton <akpm@osdl.org>
Subject: Fw: Aliases are broken with ieee1394 modules
Message-Id: <20040531050158.46aa95a3.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 31 05:03:01 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Mon, 31 May 2004 08:04:24 +0600
From: "Alexander E. Patrakov" <patrakov@ums.usu.ru>
To: linux-kernel@vger.kernel.org
Subject: Aliases are broken with ieee1394 modules


This problem can be reproduced on a 2.6.6 kernel if you compile e.g. 
video1394 as a module.

The source line in drivers/ieee1394/video1394.c that is a problem:

MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_VIDEO1394 * 16);

The bad result is that in /lib/modules/2.6.6/modules.alias the following 
line appears:

alias char-major-171-1 * 16 video1394

I use gcc 3.3.2, if that matters. Similar problem exists with other 
ieee1394 modules.

-- 
Alexander E. Patrakov
Please CC: me, I am not subscribed
-
To unsubscribe from this list: send the line "unsubscribe linux-kernel" in
the body of a message to majordomo@vger.kernel.org
More majordomo info at  http://vger.kernel.org/majordomo-info.html
Please read the FAQ at  http://www.tux.org/lkml/



