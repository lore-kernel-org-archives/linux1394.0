From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 1/11] Remove "select NET"
Message-ID: <20050201192726.GO18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:30:03 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

"select NET" was added at r1235 as part of a merge with Linus's bitkeeper,
apparently in error.

Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: ieee1394/Kconfig
===================================================================
--- ieee1394.orig/Kconfig	2004-12-16 12:19:56.000000000 -0500
+++ ieee1394/Kconfig	2005-01-31 11:04:50.000000000 -0500
@@ -5,7 +5,6 @@ menu "IEEE 1394 (FireWire) support"
 config IEEE1394
 	tristate "IEEE 1394 (FireWire) support"
 	depends on PCI || BROKEN
-	select NET
 	help
 	  IEEE 1394 describes a high performance serial bus, which is also
 	  known as FireWire(tm) or i.Link(tm) and is used for connecting all



