From: Geert Uytterhoeven <geert@linux-m68k.org>
Subject: [PATCH] ieee1394 missing include
Message-ID: <Pine.GSO.4.58.0404061331580.4158@waterleaf.sonytel.be>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  6 04:33:04 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@debian.org>
Cc: Linux Kernel Development <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

in_interrupt() needs <linux/sched.h> on some platforms

--- linux-2.6.5/drivers/ieee1394/csr1212.h.orig	2004-02-29 09:31:37.000000000 +0100
+++ linux-2.6.5/drivers/ieee1394/csr1212.h	2004-02-29 12:37:11.000000000 +0100
@@ -37,6 +37,7 @@
 #include <linux/types.h>
 #include <linux/slab.h>
 #include <linux/interrupt.h>
+#include <linux/sched.h>

 #define CSR1212_MALLOC(size)		kmalloc((size), in_interrupt() ? GFP_ATOMIC : GFP_KERNEL)
 #define CSR1212_FREE(ptr)		kfree(ptr)

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds



