From: Rob Miller <rob@janerob.com>
Subject: Re: TSB43AB22/A Toshiba patch
In-Reply-To: <d120d50005020806122befb341@mail.gmail.com>
Message-ID: <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home>
References: <Pine.LNX.4.61.0502080802200.21283@vista.rtm.home>
 <d120d50005020806122befb341@mail.gmail.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 15:25:26 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dtor_core@ameritech.net
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 8 Feb 2005, Dmitry Torokhov wrote:

> On Tue, 8 Feb 2005 13:13:51 +0100 (WAT), Rob Miller <rob@janerob.com> wrote:

>> +MODULE_PARM_DESC(toshiba, "Toshiba Legacy-Free BIOS workaround (default=0).");

> This is probably best done using DMI parser to automatically detect
> affected boxes and apply the workaround instead of having module
> parameter.

Indeed that seems correct, howcome no one mentioned it in the previous 
thread?  :-)  Seems like this might be a long-ish list of boxes, but 
searching the web turns up multiple examples of TSB43AB22/A controllers on 
Toshiba laptops currently working.  I know from the Japanese web page that 
the Libretto L1 is affected, and I suspect that the 5105-s607 (US version 
of my UK laptop) is affected, but don't know the DMI data for either of 
these.

Be that as it may, here's the current revision of the patch.  Probably the 
dmi_system_id table should go into ohci1394.h ?

rob.


--- linux-2.6.11-rc3-orig/drivers/ieee1394/ohci1394.c	2005-02-08 21:37:41.000000000 +0100
+++ linux/drivers/ieee1394/ohci1394.c	2005-02-09 00:18:59.000000000 +0100
@@ -3180,6 +3180,23 @@
  	return err;				\
  } while (0)

+
+/* Some Toshiba laptops need extra code to enable their TI TSB43AB22/A for the probe */
+
+#if defined(__i386__)
+#include <linux/dmi.h>
+static struct dmi_system_id extra_init_dmi_table[] = {
+       {
+               .ident = "Toshiba Satellite 5100-501",
+               .matches = {
+                       DMI_MATCH(DMI_SYS_VENDOR, "TOSHIBA"),
+                       DMI_MATCH(DMI_PRODUCT_NAME , "S5100-501"),
+	       },
+       },
+       { }
+};
+#endif
+
  static int __devinit ohci1394_pci_probe(struct pci_dev *dev,
  					const struct pci_device_id *ent)
  {
@@ -3188,12 +3205,37 @@
  	struct hpsb_host *host;
  	struct ti_ohci *ohci;	/* shortcut to currently handled device */
  	unsigned long ohci_base;
+ 
+	u16  toshiba_pcls;
+	int toshiba=0;
+
+#if defined(__i386__)
+	if (dmi_check_system(extra_init_dmi_table)) {
+	        PRINT_G(KERN_INFO, "Toshiba %s detected, enabling extra initialization code",
+			dmi_get_system_info(DMI_PRODUCT_NAME));
+		toshiba=1;
+	}
+#endif

  	if (version_printed++ == 0)
  		PRINT_G(KERN_INFO, "%s", version);

+	if (toshiba) {
+	        dev->current_state = 4;
+		pci_read_config_word(dev,PCI_CACHE_LINE_SIZE,&toshiba_pcls);
+	}
+
          if (pci_enable_device(dev))
  		FAIL(-ENXIO, "Failed to enable OHCI hardware");
+
+	if (toshiba) {
+	        mdelay(10);
+	        pci_write_config_word(dev,PCI_CACHE_LINE_SIZE,toshiba_pcls);
+	        pci_write_config_word(dev,PCI_INTERRUPT_LINE,dev->irq);
+	        pci_write_config_dword(dev,PCI_BASE_ADDRESS_0,pci_resource_start(dev, 0));
+	        pci_write_config_dword(dev,PCI_BASE_ADDRESS_1,pci_resource_start(dev, 1));
+	}
+
          pci_set_master(dev);

  	host = hpsb_alloc_host(&ohci1394_driver, sizeof(struct ti_ohci), &dev->dev);



