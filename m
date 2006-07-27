Date: Thu, 27 Jul 2006 21:58:38 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] Re: x86_64-mm-ieee1394-early.patch  (was Re:
	2.6.17-mm3)
In-Reply-To: <200606281054.16906.ak@suse.de>
Message-ID: <tkrat.5d566c45c3d3a7d1@s5r6.in-berlin.de>
References: <20060627015211.ce480da6.akpm@osdl.org>
	<44A112F8.50104@s5r6.in-berlin.de>
	<6019a8e7463a2cd6ee436e03071c65bd@bga.com>
	<200606281054.16906.ak@suse.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andi Kleen <ak@suse.de>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, Milton Miller <miltonm@bga.com>

On 28 Jun, Andi Kleen wrote:
> 
>> >
>> > Perhaps it doesn't matter, but shouldn't it rather be a
>> > subsys_initcall(ieee1394_init)?
> 
> It can't be too early because then it might be before PCI and other
> stuff it uses. fs_* is still before most other drivers.
> 
>> 
>> and the #ifdef MODULE is not necessary, init.h detects building for
>> a module and coverts all *_initcall to module_init.
> 
> Fair point.
> 
> -Andi


From: Andi Kleen <ak@suse.de>
Subject: Initialize ieee1394 early when built in

This makes debugging with firescope easier.

Signed-off-by: Andi Kleen <ak@suse.de> (original patch)

Update:
 - no need for #ifdef MODULE
 - add comment in ieee1394_core, more verbose comment in ohci1394

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de> (update)
---
 drivers/ieee1394/ieee1394_core.c |    2 +-
 drivers/ieee1394/ohci1394.c      |    4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c	2006-07-23 20:41:45.000000000 +0200
+++ linux/drivers/ieee1394/ieee1394_core.c	2006-07-27 21:49:58.000000000 +0200
@@ -1170,7 +1170,7 @@ static void __exit ieee1394_cleanup(void
 	unregister_chrdev_region(IEEE1394_CORE_DEV, 256);
 }
 
-module_init(ieee1394_init);
+fs_initcall(ieee1394_init); /* same as ohci1394 */
 module_exit(ieee1394_cleanup);
 
 /* Exported symbols */
Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c	2006-07-23 20:41:45.000000000 +0200
+++ linux/drivers/ieee1394/ohci1394.c	2006-07-27 21:48:19.000000000 +0200
@@ -3722,5 +3722,7 @@ static int __init ohci1394_init(void)
 	return pci_register_driver(&ohci1394_pci_driver);
 }
 
-module_init(ohci1394_init);
+/* Register before most other device drivers.
+ * Useful for remote debugging via physical DMA, e.g. using firescope. */
+fs_initcall(ohci1394_init);
 module_exit(ohci1394_cleanup);





