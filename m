Date: Sat, 11 Nov 2006 00:26:24 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update 3/3] ieee1394: ohci1394: call PMac code in shutdown
	only for proper machines
In-Reply-To: <tkrat.210c1fb372b68f41@s5r6.in-berlin.de>
Message-ID: <tkrat.9fa7eb5af4b571c3@s5r6.in-berlin.de>
References: <454DBFE7.3090800@s5r6.in-berlin.de> 
	<1162724083.28571.235.camel@localhost.localdomain> 
	<454DC985.2020203@s5r6.in-berlin.de> <20061106165752.GA25595@aepfle.de>
	<1162851570.28571.361.camel@localhost.localdomain> 
	<20061107070839.GA31460@aepfle.de> 
	<1162883865.28571.439.camel@localhost.localdomain> 
	<tkrat.bedb19657ae90fd7@s5r6.in-berlin.de> 
	<tkrat.fa66c98c1012e645@s5r6.in-berlin.de>
	<1163200208.4982.193.camel@localhost.localdomain>
	<tkrat.8573138b9ed5f558@s5r6.in-berlin.de>
	<tkrat.210c1fb372b68f41@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linuxppc-dev@ozlabs.org, Gioele Barabucci <dev@gioelebarabucci.com>, Olaf Hering <olaf@aepfle.de>, Benjamin Herrenschmidt <benh@kernel.crashing.org>

There has been an if(...) missing, for ages.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/ohci1394.c |    2 +-
 1 files changed, 1 insertion(+), 1 deletion(-)

Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c	2006-11-11 00:13:45.000000000 +0100
+++ linux/drivers/ieee1394/ohci1394.c	2006-11-11 00:16:37.000000000 +0100
@@ -3517,7 +3517,7 @@ static void ohci1394_pci_remove(struct p
 #ifdef CONFIG_PPC_PMAC
 	/* On UniNorth, power down the cable and turn off the chip clock
 	 * to save power on laptops */
-	{
+	if (machine_is(powermac)) {
 		struct device_node* ofn = pci_device_to_OF_node(ohci->dev);
 
 		if (ofn) {





