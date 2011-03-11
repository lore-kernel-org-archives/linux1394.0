Date: Fri, 11 Mar 2011 04:17:27 +0300
From: Oleg Drokin <green@localhost>
Subject: [PATCH] Misleading kfree in ohci.c::pci_probe/remove
Message-ID: <20110311011727.GA2710308@fiona.linuxhacker.ru>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello!

 It seems drivers/firewire/ohci.c is making some optimistic assumptions
 about struct fw_ohci and that member "card" will always remain the first
 member of the struct.
 Plus it's probably going to confuse a lot of static code analyzers too.

 So I wonder if there is a good reason not to free the ohci struct just
 like it was allocated instead of the tricky &ohci->card way?

 Plese consider the patch below.

Signed-off-by: Oleg Drokin <green@localhost>

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index bd3c61b..a4db465 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3266,7 +3266,7 @@ static int __devinit pci_probe(struct pci_dev *dev,
  fail_disable:
 	pci_disable_device(dev);
  fail_free:
-	kfree(&ohci->card);
+	kfree(ohci);
 	pmac_ohci_off(dev);
  fail:
 	if (err == -ENOMEM)
@@ -3310,7 +3310,7 @@ static void pci_remove(struct pci_dev *dev)
 	pci_iounmap(dev, ohci->registers);
 	pci_release_region(dev, 0);
 	pci_disable_device(dev);
-	kfree(&ohci->card);
+	kfree(ohci);
 	pmac_ohci_off(dev);
 
 	fw_notify("Removed fw-ohci device.\n");



