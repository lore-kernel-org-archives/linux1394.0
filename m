Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest
	ieee1394 Drivers
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040221040832.GA672@phunnypharm.org>
References: <200402192314.i1JNESUA009647@einhorn.in-berlin.de>
	 <20040221040139.13438.qmail@web21401.mail.yahoo.com>
	 <20040221040832.GA672@phunnypharm.org>
Message-Id: <1077338896.5322.19.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 20 20:55:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Secure Z <securez1984@yahoo.com>
Cc: Ben Collins <bcollins@debian.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Fri, 2004-02-20 at 20:08, Ben Collins wrote:
> > ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
> > MMIO=[30000800-30000fff]  Max Packet=[65536]
> 
> Nothing that I am working on is going to fix this. This is something
> peculiar with your hardware. I have no way to reproduce it. You may want
> to contact your vendor to see if they have any information.

If I were to make a guess, I'd say the serial EEPROM that the OHCI chip
reads on powerup is completely empty.  The patch below will tell you
very quickly.  If all the "EEPROM" lines have 0xff for the data, then it
is empty.

Index: ohci1394.c
===================================================================
--- ohci1394.c  (revision 1144)
+++ ohci1394.c  (working copy)
@@ -3273,6 +3273,21 @@
                              OHCI1394_AsRspTrContextBase) < 0)
                FAIL(-ENOMEM, "Failed to allocate AT Resp context");
  
+       {
+               int i;
+
+               reg_write(ohci, OHCI1394_GUID_ROM, 0x80000000);
+
+               for (i = 0; i < 1000000 && (reg_read(ohci, OHCI1394_GUID_ROM) & 0x80000000); i++);
+
+               for (i = 0; i < 0x20; i++) {
+                       reg_write(ohci, OHCI1394_GUID_ROM, 0x02000000);
+                       PRINT(KERN_INFO, ohci->id, "EEPROM %02x: %02x", i,
+                             (reg_read(ohci, OHCI1394_GUID_ROM) >> 16) & 0xff);
+               }
+
+       }
+
        /* Start off with a soft reset, to clear everything to a sane
         * state. */
        ohci_soft_reset(ohci);





