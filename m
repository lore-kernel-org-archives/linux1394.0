From: Olaf Hering <olh@suse.de>
Subject: [PATCH] ethtool ioctls for eth1394 / 2.4
Message-ID: <20030614204713.GA12000@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 13:48:07 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jeff Garzik <jgarzik@pobox.com>

Hi,

this adds ethtool ioctl handling to eth1394.o

I'm not sure what to fill in ->bus_info. any ideas? Can there be more
than one interface, or only one per host? Well, multiple FW cards could
lead to more than one network interface.


Index: eth1394.c
===================================================================
--- eth1394.c	(revision 953)
+++ eth1394.c	(working copy)
@@ -62,6 +62,8 @@
 #include <linux/tcp.h>
 #include <linux/skbuff.h>
 #include <linux/bitops.h>
+#include <linux/ethtool.h>
+#include <asm/uaccess.h>
 #include <asm/delay.h>
 #include <asm/semaphore.h>
 #include <net/arp.h>
@@ -76,17 +78,18 @@
 #include "eth1394.h"
 
 #define ETH1394_PRINT_G(level, fmt, args...) \
-	printk(level ETHER1394_DRIVER_NAME": "fmt, ## args)
+	printk(level "%s: "fmt, driver_name, ## args)
 
 #define ETH1394_PRINT(level, dev_name, fmt, args...) \
-	printk(level ETHER1394_DRIVER_NAME": %s: " fmt, dev_name, ## args)
+	printk(level "%s: %s: " fmt, driver_name, dev_name, ## args)
 
 #define DEBUG(fmt, args...) \
-	printk(KERN_ERR "eth1394:%s[%d]: "fmt"\n", __FUNCTION__, __LINE__, ## args)
-#define TRACE() printk(KERN_ERR "eth1394:%s[%d] ---- TRACE\n", __FUNCTION__, __LINE__)
+	printk(KERN_ERR "%s:%s[%d]: "fmt"\n", driver_name, __FUNCTION__, __LINE__, ## args)
+#define TRACE() printk(KERN_ERR "%s:%s[%d] ---- TRACE\n", driver_name, __FUNCTION__, __LINE__)
 
+#define IEEE1394_REV "$Rev$"
 static char version[] __devinitdata =
-	"$Rev$ Ben Collins <bcollins@debian.org>";
+	IEEE1394_REV " Ben Collins <bcollins@debian.org>";
 
 struct fragment_info {
 	struct list_head list;
@@ -105,7 +108,7 @@
 };
 
 /* Our ieee1394 highlevel driver */
-#define ETHER1394_DRIVER_NAME "ether1394"
+static const char driver_name[] = "ether1394";
 
 static kmem_cache_t *packet_task_cache;
 
@@ -156,6 +159,8 @@
 static int ether1394_tx(struct sk_buff *skb, struct net_device *dev);
 static void ether1394_iso(struct hpsb_iso *iso);
 
+static int ether1394_do_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd);
+static int ether1394_ethtool_ioctl(struct net_device *dev, void *useraddr);
 
 static int ether1394_init_bc(struct net_device *dev)
 {
@@ -331,8 +336,8 @@
 	priv->sspd[ALL_NODES] = SPEED_MAX;
 	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_MAX];
 #else
-	priv->sspd[ALL_NODES] = SPEED_100;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_100];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_100;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_100];
 #endif
 
 	priv->bc_state = ETHER1394_BC_CHECK;
@@ -386,6 +391,7 @@
 	dev->header_cache_update= ether1394_header_cache_update;
 	dev->hard_header_parse	= ether1394_header_parse;
 	dev->set_mac_address	= ether1394_mac_addr;
+	dev->do_ioctl		= ether1394_do_ioctl;
 
 	/* Some constants */
 	dev->watchdog_timeo	= ETHER1394_TIMEOUT;
@@ -1570,6 +1576,59 @@
 	return 0;  /* returning non-zero causes serious problems */
 }
 
+static int ether1394_do_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
+{
+	switch(cmd) {
+	case SIOCETHTOOL:
+		return ether1394_ethtool_ioctl(dev, (void *) ifr->ifr_data);
+
+	case SIOCGMIIPHY:		/* Get address of MII PHY in use. */
+	case SIOCDEVPRIVATE:		/* for binary compat, remove in 2.5 */
+	case SIOCGMIIREG:		/* Read MII PHY register. */
+	case SIOCDEVPRIVATE+1:		/* for binary compat, remove in 2.5 */
+	case SIOCSMIIREG:		/* Write MII PHY register. */
+	case SIOCDEVPRIVATE+2:		/* for binary compat, remove in 2.5 */
+	default:
+		return -EOPNOTSUPP;
+	}
+};
+static int ether1394_ethtool_ioctl(struct net_device *dev, void *useraddr)
+{
+	u32 ethcmd;
+	int ret;
+
+	ret = -EOPNOTSUPP;
+
+	if (get_user(ethcmd, (u32 *)useraddr)){
+		ret = -EFAULT;
+		goto out;
+	}
+
+	switch (ethcmd) {
+	case ETHTOOL_GDRVINFO: {
+		struct ethtool_drvinfo info = { ETHTOOL_GDRVINFO };
+		strcpy (info.driver, driver_name);
+		strcpy (info.version, IEEE1394_REV);
+		/* FIXME XXX provide sane businfo */
+		strcpy (info.bus_info, "ieee1394");
+		ret = 0;
+		if (copy_to_user (useraddr, &info, sizeof (info)))
+			ret = -EFAULT;
+		break;
+	}
+	case ETHTOOL_GSET:
+	case ETHTOOL_SSET:
+	case ETHTOOL_NWAY_RST:
+	case ETHTOOL_GLINK:
+	case ETHTOOL_GMSGLVL:
+	case ETHTOOL_SMSGLVL:
+	default:
+		break;
+	}
+out:
+	return ret;
+};
+
 /* Function for incoming 1394 packets */
 static struct hpsb_address_ops addr_ops = {
 	.write =	ether1394_write,
@@ -1577,7 +1636,7 @@
 
 /* Ieee1394 highlevel driver functions */
 static struct hpsb_highlevel eth1394_highlevel = {
-	.name =		ETHER1394_DRIVER_NAME,
+	.name =		driver_name,
 	.add_host =	ether1394_add_host,
 	.remove_host =	ether1394_remove_host,
 	.host_reset =	ether1394_host_reset,

-- 
USB is for mice, FireWire is for men!



