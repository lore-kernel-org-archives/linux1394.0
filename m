From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: [PATCH] make nforce2 firewire work on Epox 8RDA+ motherboards
References: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com> <200310282131.20210.adq_dvb@lidskialf.net>
In-Reply-To: <200310282131.20210.adq_dvb@lidskialf.net>
MIME-Version: 1.0
Message-Id: <200310282148.43943.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 13:50:16 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Ben Collins <bcollins@debian.org>

This patch is against the latest SVN version of ieee1394. Patches against 
latest development versions of the 2.4/2.6 kernels in a short while and will be crossposted 
to LKML.

Basically, it just turns off the Disabled bit for each firewire port on the PHY device.


Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 1076)
+++ ohci1394.c	(working copy)
@@ -500,6 +500,7 @@
 static void ohci_initialize(struct ti_ohci *ohci)
 {
 	char irq_buf[16];
+	int numports, port;
 	quadlet_t buf;
 
 	spin_lock_init(&ohci->phy_reg_lock);
@@ -611,6 +612,14 @@
 	      pci_resource_start(ohci->dev, 0),
 	      pci_resource_start(ohci->dev, 0) + OHCI1394_REGISTER_SIZE - 1,
 	      ohci->max_packet_size);
+	
+	/* enable all ports on the PHY, in case the BIOS has neglected to */
+	numports = get_phy_reg(ohci, 2) & 0xf;
+	for(port=0; port < numports; port++) {
+		// choose the port and enable it
+		set_phy_reg(ohci, 7, (0 << 5) | (port & 0xf));
+		set_phy_reg(ohci, 8, (get_phy_reg(ohci, 8) & ~1));
+	}
 }
 
 /* 




