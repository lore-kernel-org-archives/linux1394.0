Message-Id: <20040606.190917.41640876.yosimoto@limu.is.kyushu-u.ac.jp>
Subject: [PATCH] fix possible null pointer dereferences in video1394.c
From: Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>
Mime-Version: 1.0
Content-Type: Multipart/Mixed;
 boundary="--Next_Part(Sun_Jun__6_19_09_17_2004_979)--"
Content-Transfer-Encoding: 7bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun  6 03:11:09 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

----Next_Part(Sun_Jun__6_19_09_17_2004_979)--
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

 Hi All,

 I found some possible null pointer dereferences in video1394.c.
 Proposed patch is attached.

 thanks,
 yoshimoto

----Next_Part(Sun_Jun__6_19_09_17_2004_979)--
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline; filename="patch.diff"

Index: video1394.c
===================================================================
--- video1394.c	(revision 1220)
+++ video1394.c	(working copy)
@@ -864,6 +864,7 @@
 			return -EFAULT;
 
 		d = find_ctx(&ctx->context_list, OHCI_ISO_RECEIVE, v.channel);
+		if (d == NULL) return -EFAULT;
 
 		if ((v.buffer<0) || (v.buffer>d->num_desc)) {
 			PRINT(KERN_ERR, ohci->host->id,
@@ -926,6 +927,7 @@
 			return -EFAULT;
 
 		d = find_ctx(&ctx->context_list, OHCI_ISO_RECEIVE, v.channel);
+		if (d == NULL) return -EFAULT;
 
 		if ((v.buffer<0) || (v.buffer>d->num_desc)) {
 			PRINT(KERN_ERR, ohci->host->id,
@@ -1009,6 +1011,7 @@
 			return -EFAULT;
 
 		d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, v.channel);
+		if (d == NULL) return -EFAULT;
 
 		if ((v.buffer<0) || (v.buffer>d->num_desc)) {
 			PRINT(KERN_ERR, ohci->host->id,
@@ -1112,6 +1115,7 @@
 			return -EFAULT;
 
 		d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, v.channel);
+		if (d == NULL) return -EFAULT;
 
 		if ((v.buffer<0) || (v.buffer>d->num_desc)) {
 			PRINT(KERN_ERR, ohci->host->id,

----Next_Part(Sun_Jun__6_19_09_17_2004_979)----



