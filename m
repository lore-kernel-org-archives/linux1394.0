From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 5/7] Allow to build a firewire stack in usermode-linux.
Date: Sat, 06 Oct 2007 22:23:46 +0200
Message-ID: <20071006202346.29219.73693.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

Signed-off-by: Yann Dirson <ydirson@altern.org>
---

 arch/um/Kconfig |    4 ++++
 1 files changed, 4 insertions(+), 0 deletions(-)

diff --git a/arch/um/Kconfig b/arch/um/Kconfig
index e6ff302..d22990a 100644
--- a/arch/um/Kconfig
+++ b/arch/um/Kconfig
@@ -314,6 +314,10 @@ source "drivers/net/Kconfig"
 
 source "drivers/connector/Kconfig"
 
+menu "IEEE 1394 (FireWire) support"
+source "drivers/firewire/Kconfig"
+endmenu
+
 source "fs/Kconfig"
 
 source "security/Kconfig"


