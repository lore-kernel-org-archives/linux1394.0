Message-ID: <3E4173BE.C86A54E1@verizon.net>
From: "Randy.Dunlap" <randy.dunlap@verizon.net>
MIME-Version: 1.0
Subject: [PATCH] eth1394 memleak
Content-Type: multipart/mixed;
 boundary="------------88A95A29EAC3348DA6B0E748"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  5 12:30:21 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-devel@lists.sourceforge.net, bcollins@debian.org

This is a multi-part message in MIME format.
--------------88A95A29EAC3348DA6B0E748
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi,

The Stanford Checker reported a possible memory leak
in eth1394.  Here's a patch to 2.5.59 that corrects it.
Please apply.

Thanks,
~Randy
--------------88A95A29EAC3348DA6B0E748
Content-Type: text/plain; charset=us-ascii;
 name="eth1394-memleak.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="eth1394-memleak.patch"

diff -Naur ./drivers/ieee1394/eth1394.c%LEAK ./drivers/ieee1394/eth1394.c
--- ./drivers/ieee1394/eth1394.c%LEAK	Thu Jan 16 18:22:19 2003
+++ ./drivers/ieee1394/eth1394.c	Tue Feb  4 21:48:44 2003
@@ -368,6 +368,7 @@
 	if (register_netdev (dev)) {
 		ETH1394_PRINT (KERN_ERR, dev->name, "Error registering network driver\n");
 		kfree (dev);
+		kfree (hi);
 		return;
 	}
 

--------------88A95A29EAC3348DA6B0E748--




