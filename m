From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] make nforce2 firewire work on Epox 8RDA+ motherboards
Message-ID: <20040223201553.GF1463@phunnypharm.org>
References: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com> <200310282131.20210.adq_dvb@lidskialf.net> <200310282148.43943.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310282148.43943.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 12:44:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Mark Knecht <mknecht@controlnet.com>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Tue, Oct 28, 2003 at 09:48:43PM +0000, Andrew de Quincey wrote:
> This patch is against the latest SVN version of ieee1394. Patches against 
> latest development versions of the 2.4/2.6 kernels in a short while and will be crossposted 
> to LKML.
> 
> Basically, it just turns off the Disabled bit for each firewire port on the PHY device.

Could you tell me if the attached patch works the same for you? I'm not
sure it is correct, but it may just help in this case.

===== drivers/ieee1394/ohci1394.c 1.53 vs edited =====
--- 1.53/drivers/ieee1394/ohci1394.c	Sun Feb 22 11:08:07 2004
+++ edited/drivers/ieee1394/ohci1394.c	Mon Feb 23 15:13:00 2004
@@ -501,6 +501,7 @@
 {
 	char irq_buf[16];
 	quadlet_t buf;
+	int num_ports, i;
 
 	spin_lock_init(&ohci->phy_reg_lock);
 	spin_lock_init(&ohci->event_lock);
@@ -610,6 +607,19 @@
 	      pci_resource_start(ohci->dev, 0),
 	      pci_resource_start(ohci->dev, 0) + OHCI1394_REGISTER_SIZE - 1,
 	      ohci->max_packet_size);
+
+	/* Check all of our ports to make sure that if anything is
+	 * connected, we enable that port. */
+	num_ports = get_phy_reg(ohci, 2) & 0xf;
+	for (i = 0; i < num_ports; i++) {
+		unsigned int status;
+
+		set_phy_reg(ohci, 7, i);
+		status = get_phy_reg(ohci, 8);
+
+		if (status & 0x20)
+			set_phy_reg(ohci, 8, status & ~1);
+	}
 }
 
 /* 

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



