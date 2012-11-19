From: Bill Pemberton <wfp5p@viridian.itc.virginia.edu>
Subject: [PATCH 228/493] firewire: remove use of __devinit
Date: Mon, 19 Nov 2012 13:22:57 -0500
Message-Id: <1353349642-3677-228-git-send-email-wfp5p@viridian.itc.virginia.edu>
In-Reply-To: <1353349642-3677-1-git-send-email-wfp5p@viridian.itc.virginia.edu>
References: <1353349642-3677-1-git-send-email-wfp5p@viridian.itc.virginia.edu>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gregkh@linuxfoundation.org
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

CONFIG_HOTPLUG is going away as an option so __devinit is no longer
needed.

Signed-off-by: Bill Pemberton <wfp5p@viridian.itc.virginia.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de> 
Cc: linux1394-devel@lists.sourceforge.net 
---
 drivers/firewire/nosy.c | 2 +-
 drivers/firewire/ohci.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/nosy.c b/drivers/firewire/nosy.c
index 4ebfb22..7a712b9 100644
--- a/drivers/firewire/nosy.c
+++ b/drivers/firewire/nosy.c
@@ -529,7 +529,7 @@ remove_card(struct pci_dev *dev)
 
 #define RCV_BUFFER_SIZE (16 * 1024)
 
-static int __devinit
+static int
 add_card(struct pci_dev *dev, const struct pci_device_id *unused)
 {
 	struct pcilynx *lynx;
diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 834e71d..f25610b 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3537,7 +3537,7 @@ static inline void pmac_ohci_on(struct pci_dev *dev) {}
 static inline void pmac_ohci_off(struct pci_dev *dev) {}
 #endif /* CONFIG_PPC_PMAC */
 
-static int __devinit pci_probe(struct pci_dev *dev,
+static int pci_probe(struct pci_dev *dev,
 			       const struct pci_device_id *ent)
 {
 	struct fw_ohci *ohci;
-- 
1.8.0




