Date: Tue, 24 Oct 2006 11:19:11 -0700
From: Randy Dunlap <randy.dunlap@oracle.com>
Subject: [PATCH] ieee1394: only build OUI database files if config enabled
Message-Id: <20061024111911.78309dbc.randy.dunlap@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: akpm <akpm@osdl.org>, stefanr@s5r6.in-berlin.de

From: Randy Dunlap <randy.dunlap@oracle.com>

Only build IEEE1394 OUI database files if the config option is enabled.

Signed-off-by: Randy Dunlap <randy.dunlap@oracle.com>
---
 drivers/ieee1394/Makefile |    5 ++++-
 1 files changed, 4 insertions(+), 1 deletion(-)

--- linux-2619-rc3-pv.orig/drivers/ieee1394/Makefile
+++ linux-2619-rc3-pv/drivers/ieee1394/Makefile
@@ -3,8 +3,11 @@
 #
 
 ieee1394-objs := ieee1394_core.o ieee1394_transactions.o hosts.o \
-		 highlevel.o csr.o nodemgr.o oui.o dma.o iso.o \
+		 highlevel.o csr.o nodemgr.o dma.o iso.o \
 		 csr1212.o config_roms.o
+ifdef CONFIG_IEEE1394_OUI_DB
+ieee1394-objs += oui.o
+endif
 
 obj-$(CONFIG_IEEE1394) += ieee1394.o
 obj-$(CONFIG_IEEE1394_PCILYNX) += pcilynx.o


---



