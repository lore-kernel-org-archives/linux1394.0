Subject: Re: Some VIA based OHCI adapters return bogus max_packet
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <200403012239.i21Mdt0f030168@einhorn.in-berlin.de>
References: <200403012239.i21Mdt0f030168@einhorn.in-berlin.de>
Message-Id: <1078192976.4681.3.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 18:16:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

On Mon, 2004-03-01 at 14:42, Stefan Richter wrote:
> On 24 Feb, Ben Collins wrote:
> >>  2. checks for other characteristic features of the affected
> >>     adapters, e.g. OHCI version 1.0 or even a manufacturer ID(?),
> >>  3. logs a warning, and finally
> >>  4. overrides max_packet with 2048?
> > 
> > There are already VENDOR checks in ohci_initialize. Add another one for
> > this card.
> 
> And should we also
> 
>     5. write the override value back into the bus options
>        register?
> 
> Furthermore, should we add an override of 512 for everything that
> is below 512? OHCI 1.0 and OHCI 1.1 both state that a max_rec
> (IOW max_packet) of at least 512 shall be supported. However my
> opinion is since the driver is Free Software, fixes for
> hypothetical problems are not worth the mess. So far, only the
> older VIA VT6306 variant has been reported to be broken this way.
> 
> (I will prepare a patch for your convenience as soon as the
> feedback is complete.)

How about this patch?  If some who is having problems enables verbose
debug, then the contents of the serial EEPROM will be output to help
determine of its corrupted, erased, or whatever.  At the very least, it
may be possible to determine if certain manufacturers have quality
control issues.


Index: ohci1394.c
===================================================================
--- ohci1394.c  (revision 1179)
+++ ohci1394.c  (working copy)
@@ -620,6 +620,39 @@
                if (status & 0x20)
                        set_phy_reg(ohci, 8, status & ~1);
        }
+
+        /* Serial EEPROM Sanity check. */
+        if ((ohci->max_packet_size < 512) ||
+           (ohci->max_packet_size > 4096)) {
+               /* Serial EEPROM contents are suspect, set a sane max packet
+                * size and print the raw contents for bug reports if verbose
+                * debug is enabled. */
+#ifdef CONFIG_IEEE1394_VERBOSEDEBUG
+               int i;
+#endif
+
+               PRINT(KERN_DEBUG, "Serial EEPROM has suspicious values, "
+                      "attempting to setting max_packet_size to 512 bytes");
+               reg_write(ohci, OHCI1394_BusOptions,
+                         (reg_read(ohci, OHCI1394_BusOptions) & 0xf007) | 0x8002);
+               ohci->max_packet_size = 512;
+#ifdef CONFIG_IEEE1394_VERBOSEDEBUG
+               PRINT(KERN_DEBUG, "    EEPROM Present: %d",
+                     (reg_read(ohci, OHCI1394_Version) >> 24) & 0x1);
+               reg_write(ohci, OHCI1394_GUID_ROM, 0x80000000);
+
+               for (i = 0;
+                    ((i < 1000) &&
+                     (reg_read(ohci, OHCI1394_GUID_ROM) & 0x80000000)); i++)
+                       udelay(10);
+
+               for (i = 0; i < 0x20; i++) {
+                       reg_write(ohci, OHCI1394_GUID_ROM, 0x02000000);
+                       PRINT(KERN_DEBUG, "    EEPROM %02x: %02x", i,
+                             (reg_read(ohci, OHCI1394_GUID_ROM) >> 16) & 0xff);
+               }
+#endif
+       }
 }
  
 /*



-- 
Steve Kinneberg




