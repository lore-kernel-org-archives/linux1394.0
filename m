From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: [PATCH] eth1394: use SET_NETDEV_DEV() for udev
Message-Id: <20041130170325.330b5d2c.rddunlap@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 30 17:24:09 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, akpm <akpm@osdl.org>

(resend)


Use SET_NETDEV_DEV() so that the device works correctly with udev.

diffstat:=
 drivers/ieee1394/eth1394.c |    1 +
 1 files changed, 1 insertion(+)

Signed-off-by: Randy Dunlap <rddunlap@osdl.org>

diff -Naurp ./drivers/ieee1394/eth1394.c~eth1394_sysfs ./drivers/ieee1394/eth1394.c
--- ./drivers/ieee1394/eth1394.c~eth1394_sysfs	2004-10-20 16:01:51.765776760 -0700
+++ ./drivers/ieee1394/eth1394.c	2004-10-20 16:27:33.126454320 -0700
@@ -600,6 +600,7 @@ static void ether1394_add_host (struct h
         }
 
 	SET_MODULE_OWNER(dev);
+	SET_NETDEV_DEV(dev, &host->device);
 
 	priv = netdev_priv(dev);
 


---



