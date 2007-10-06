From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 4/7] firewire: tune dependencies for firewire support.
Date: Sat, 06 Oct 2007 22:23:41 +0200
Message-ID: <20071006202341.29219.71024.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

* PCI support is currently required by all in-tree HCIs from
all 1394 stacks, but other HCI drivers should be able to use
a 1394 core even if they don't have PCI (eg. gp2lynx, vhci).

* The BROKEN dependency should also not hide the Juju stack, which
is tagged EXPERIMENTAL on its own.

* SBP2 requires DMA.

Signed-off-by: Yann Dirson <ydirson@altern.org>
---

 drivers/firewire/Kconfig |    2 +-
 drivers/ieee1394/Kconfig |    1 -
 2 files changed, 1 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/Kconfig b/drivers/firewire/Kconfig
index d011a76..c1b3151 100644
--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -61,7 +61,7 @@ config FIREWIRE_OHCI
 
 config FIREWIRE_SBP2
 	tristate "Support for storage devices (SBP-2 protocol driver)"
-	depends on FIREWIRE && SCSI
+	depends on FIREWIRE && SCSI && DMA
 	help
 	  This option enables you to use SBP-2 devices connected to a
 	  FireWire bus.  SBP-2 devices include storage devices like
diff --git a/drivers/ieee1394/Kconfig b/drivers/ieee1394/Kconfig
index 545663e..aacb1fa 100644
--- a/drivers/ieee1394/Kconfig
+++ b/drivers/ieee1394/Kconfig
@@ -1,5 +1,4 @@
 menu "IEEE 1394 (FireWire) support"
-	depends on PCI || BROKEN
 
 source "drivers/firewire/Kconfig"
 


