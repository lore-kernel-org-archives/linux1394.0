From: Jim Radford <radford@indigita.com>
Subject: [PATCH] fix highlevel read/writes across address space boundaries
Message-ID: <20030324145409.GA4608@control2.indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 06:55:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All,

Highlevel writes across separately allocated but contiguous address
spaces lead to corruption in both 2.4 and 2.5.  This patch, against
2.4, fixes it for me.

-Jim

BTW, Would you accept a patch that converts the hpsb_address_ops read
     and write functions (like arm_read, etc.) to accept a u8* instead
     of a quadlet_t*?  They generically get passed non byte aligned
     buffers with non mod 4 lengths.  On some architectures, like arm,
     you can't even dereference u32 pointers like this without checking
     first or you will get silent memory corruption, so I think it
     is misleading to call them quadlet_t*.

Index: highlevel.c
===================================================================
--- highlevel.c	(revision 847)
+++ highlevel.c	(working copy)
@@ -302,6 +300,7 @@
                                 rcode = RCODE_TYPE_ERROR;
                         }
 
+                        (u8*)buffer += partlength;
                         length -= partlength;
                         addr += partlength;
 
@@ -347,6 +346,7 @@
                                 rcode = RCODE_TYPE_ERROR;
                         }
 
+                        (u8*)data += partlength;
                         length -= partlength;
                         addr += partlength;
 





