Message-Id: <200404051942.i35Jg0WE008997@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Call for patches
In-Reply-To: <20040401153735.GV13168@phunnypharm.org>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1681692777-1081194309=:1860"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 12:43:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

---1463798016-1681692777-1081194309=:1860
Content-Type: TEXT/plain; charset=us-ascii

On  1 Apr, Ben Collins wrote:
> Can I get people to resend patches to me that have not been merged in
> the repo? I've got some time to get things merged and sync with Linus
> again.

Here is the "max async packet size" patch for VIA VT6306 r46
again. It is not strictly necessary with the 512 Byte fallback
that was already put into the repo earlier but it may avoid 50%
throughput loss (measured with gap count of 63). Earlier
incarnations of the patch have been verified by at least 5 owners
of affected cards. Not all cards that claim to feature a VT6306
r46 need the workaround.

A side note on branches/linux-2.4: I recommend to put at least
the 512 Byte fallback into the 2.4 drivers. Though it is not
strictly a bugfix, it is nevertheless *required* to get ohci1394
going on some slightly buggy but otherwise perfectly functional
cards.
-- 
Stefan Richter
-=====-=-=-- -=-- --=-=
http://arcgraph.de/sr/

---1463798016-1681692777-1081194309=:1860
Content-Type: TEXT/plain; name="vt6306.diff"
Content-Disposition: attachment; filename="vt6306.diff"

Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 1202)
+++ trunk/ohci1394.c	(working copy)
@@ -513,8 +513,15 @@
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->csr_config_rom_bus);
 
 	/* Now get our max packet size */
-	ohci->max_packet_size =
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+	buf = reg_read(ohci, OHCI1394_BusOptions);
+	ohci->max_packet_size = 1<<(((buf>>12)&0xf)+1);
+	if (ohci->max_packet_size == 2 &&
+	    ohci->dev->vendor == PCI_VENDOR_ID_VIA &&
+	    ohci->dev->device == PCI_DEVICE_ID_VIA_6305 /*sic*/ ) {
+		DBGMSG("VT6306 r46 workaround");
+		ohci->max_packet_size = 2048;
+		reg_write(ohci, OHCI1394_BusOptions, (buf & 0xffff0fff) | 0xa000);
+	}
 
 	/* Don't accept phy packets into AR request context */
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);

---1463798016-1681692777-1081194309=:1860--



