Message-ID: <42B5348A.5050400@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: [PATCH] libraw1394.h: comment on resource allocation
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 19 01:56:49 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Add a comment that libraw does not allocate channels and bandwidth. This
is already mentioned in doc/libraw1394.sgml but an existing comment about
raw1394_iso_xmit_init may be misleading.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: trunk/src/raw1394.h
===================================================================
--- trunk/src/raw1394.h	(revision 155)
+++ trunk/src/raw1394.h	(working copy)
@@ -151,6 +151,7 @@
   * @irq_interval: maximum latency of wake-ups, in packets (-1 if you don't care)
   *
   * Allocates all user and kernel resources necessary for isochronous transmission.
+ * Channel and bandwidth allocation at the IRM is not performed.
   *
   * Returns: 0 on success or -1 on failure (sets errno)
   **/




