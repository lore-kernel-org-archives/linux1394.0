From: Bill Pemberton <wfp5p@viridian.itc.virginia.edu>
Subject: [PATCH 304/493] firewire: remove use of __devinitdata
Date: Mon, 19 Nov 2012 13:24:13 -0500
Message-Id: <1353349642-3677-304-git-send-email-wfp5p@viridian.itc.virginia.edu>
In-Reply-To: <1353349642-3677-1-git-send-email-wfp5p@viridian.itc.virginia.edu>
References: <1353349642-3677-1-git-send-email-wfp5p@viridian.itc.virginia.edu>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gregkh@linuxfoundation.org
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

CONFIG_HOTPLUG is going away as an option so __devinitdata is no
longer needed.

Signed-off-by: Bill Pemberton <wfp5p@viridian.itc.virginia.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de> 
Cc: linux1394-devel@lists.sourceforge.net 
---
 drivers/firewire/nosy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/nosy.c b/drivers/firewire/nosy.c
index 7a712b9..76b2d39 100644
--- a/drivers/firewire/nosy.c
+++ b/drivers/firewire/nosy.c
@@ -683,7 +683,7 @@ fail_disable:
 	return ret;
 }
 
-static struct pci_device_id pci_table[] __devinitdata = {
+static struct pci_device_id pci_table[] = {
 	{
 		.vendor =    PCI_VENDOR_ID_TI,
 		.device =    PCI_DEVICE_ID_TI_PCILYNX,
-- 
1.8.0




