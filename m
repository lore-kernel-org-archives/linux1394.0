Message-ID: <A11077E28200D51182EA00D0B775525306A57DCE@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: RE: [PATCH] Link Fragmentation support for eth1394
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----_=_NextPart_000_01C31609.EDA97B90"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 02:05:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>, 'Ramanathan' <rajamd@india.hp.com>

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_000_01C31609.EDA97B90
Content-Type: text/plain;
	charset="iso-8859-1"

Hi Steve,

> > > 
> > > Anyone interested in eth1394 should give this a try.

Thanks for this patch. We tried it out and it works very well. However
we found a small problem after we applied the patch on to 926. The 
loop given below (in ether1394_add_host()):
-	for(i = 0; i < ALL_NODES; i++) {
-                spin_lock_init(&priv->pdg[i].lock);
-		INIT_LIST_HEAD(&priv->pdg[i].list);
-		priv->pdg[i].sz = 0;
-	}

should happen before register_netdev(). Because, calling 
register_netdev() will eventually result in a call to 
ether1394_reset_priv() where it tries to take the lock. Since it has not
been initialized yet, it ends up hanging. 

Putting that loop before register_netdev() solves the problem.

> > 
> > What else is there to be fully rfc2734?
> 
> Off the top of my head these still need to be done (in order that I
> think they should be done):
> - Broadcast IP packets (should be fairly easy to do)
> - Config ROM entry
> - MCAP
> - Multicast IP packets
> 
> The broadcast packet support should be the easiest since all 
> that really
> needs to be done is identify the datagram to be sent as a broadcast
> message and wrap in GASP format packet and send it out on the 
> broadcast
> channel that is used for ARP packets.
> 
> Multicast depends on MCAP which I expect to be the largest remaining
> change for RFC 2734 compliance.  I haven't read through the 
> MCAP section
> in any detail yet, but I don't expect it to be as complex to 
> code up as
> the link fragmentation stuff was.
> 
> Getting Broadcast and Config ROM entry in there should be good enough
> for most users to inter-operate with other systems.
> 

The attached patch file contains modifications to ohci1394.c to add the
IP/1394 unit directory to the Config-Rom. And another change was
required to make it work with XP (& Mac as well): while "registering
our limits" by calling ether1394_register_limits(), we had to swap the
quadlets which form the sender_unique_ID. These 2 changes were required
to make it work with XP.

The attached patch file contains the changes mentioned.

We are now working on adding MCAP support to the driver. 

Cheers,
Rampi

[PS: This patch is based on rev926+Link Frag. patch; for linux-2.4]


------_=_NextPart_000_01C31609.EDA97B90
Content-Type: application/octet-stream;
	name="eth1394_xp_compat_patch"
Content-Disposition: attachment;
	filename="eth1394_xp_compat_patch"

diff -Naur rev926/branches/linux-2.4/eth1394.c work/branches/linux-2.4/eth1394.c
--- rev926/branches/linux-2.4/eth1394.c	Thu May  8 18:54:52 2003
+++ work/branches/linux-2.4/eth1394.c	Fri May  9 12:34:40 2003
@@ -336,8 +336,12 @@
 	/* Register our limits now */
 	ether1394_register_limits (phy_id, (be32_to_cpu(host->csr.rom[2]) >> 12) & 0xf,
 				   host->speed_map[(phy_id << 6) + phy_id],
+#if 0
 				   (u64)(((u64)be32_to_cpu(host->csr.rom[3]) << 32) |
 				   be32_to_cpu(host->csr.rom[4])),
+#endif
+				   (u64)(((u64)(host->csr.rom[4]) << 32) | 
+				   (host->csr.rom[3])),
 				   ETHER1394_REGION_ADDR >> 32,
 				   ETHER1394_REGION_ADDR & 0xffffffff, priv);
 
@@ -418,6 +422,12 @@
 	priv->host = host;
 	spin_lock_init(&priv->lock);
 
+	for(i = 0; i < ALL_NODES; i++) {
+                spin_lock_init(&priv->pdg[i].lock);
+		INIT_LIST_HEAD(&priv->pdg[i].list);
+		priv->pdg[i].sz = 0;
+	}
+
 	hi = hpsb_create_hostinfo(&eth1394_highlevel, host, sizeof(*hi));
 
 	if (hi == NULL)
@@ -434,11 +444,6 @@
 	hi->host = host;
 	hi->dev = dev;
 
-	for(i = 0; i < ALL_NODES; i++) {
-                spin_lock_init(&priv->pdg[i].lock);
-		INIT_LIST_HEAD(&priv->pdg[i].list);
-		priv->pdg[i].sz = 0;
-	}
 
 	/* Ignore validity in hopes that it will be set in the future.  It'll
 	 * be checked when the eth device is opened. */
diff -Naur rev926/branches/linux-2.4/ohci1394.c work/branches/linux-2.4/ohci1394.c
--- rev926/branches/linux-2.4/ohci1394.c	Fri May  2 23:43:27 2003
+++ work/branches/linux-2.4/ohci1394.c	Fri May  9 12:51:11 2003
@@ -3207,6 +3207,7 @@
 	cf_put_keyval(&cr, 0x03, reg_read(ohci,OHCI1394_VendorID) & 0xFFFFFF);
 	cf_put_refer(&cr, 0x81, 2);		/* Textual description unit */
 	cf_put_keyval(&cr, 0x0c, 0x0083c0);	/* Node capabilities */
+	cf_put_refer(&cr, 0xD1, 3);	/* IP/1394 Unit Directory */
 	/* NOTE: Add other unit referers here, and append at bottom */
 	cf_unit_end(&cr);
 
@@ -3215,6 +3216,28 @@
 	cf_put_keyval(&cr, 0, 0);
 	cf_put_1quad(&cr, 0);
 	cf_put_str(&cr, "Linux OHCI-1394");
+	cf_unit_end(&cr);
+
+	/* IP/1394 Unit Directory */
+	cf_unit_begin(&cr, 3);
+	cf_put_keyval(&cr, 0x12, 0x0000005E);	/* unit_spec_ID */
+	cf_put_refer(&cr, 0x81, 7);	/* textual descriptor */
+	cf_put_keyval(&cr, 0x13, 0x00000001);	/* unit_sw_version */
+	cf_put_refer(&cr, 0x81, 8);	/* textual descriptor */
+	cf_unit_end(&cr);
+
+	/* Textual Descriptor - "IANA" */
+	cf_unit_begin(&cr, 7);
+	cf_put_keyval(&cr, 0, 0);
+	cf_put_1quad(&cr, 0);
+	cf_put_str(&cr, "IANA");
+	cf_unit_end(&cr);
+
+	/* Textual Descriptor - "IPv4" */
+	cf_unit_begin(&cr, 8);
+	cf_put_keyval(&cr, 0, 0);
+	cf_put_1quad(&cr, 0);
+	cf_put_str(&cr, "IPv4");
 	cf_unit_end(&cr);
 
 	ohci->csr_config_rom_length = cr.data - ohci->csr_config_rom_cpu;

------_=_NextPart_000_01C31609.EDA97B90--



