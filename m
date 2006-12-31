Date: Sun, 31 Dec 2006 17:20:20 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [rfc PATCH] firewire: put old and new stack into same Kconfig submenu
In-Reply-To: <tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
Message-ID: <tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Screenshot from "make menuconfig":
...
  ?????????????????????? IEEE 1394 (FireWire) support ???????????????????????
  ?  Arrow keys navigate the menu.  <Enter> selects submenus --->.          ?
...
  ? ??????????????????????????????????????????????????????????????????????? ?
  ? ?    <M> IEEE 1394 (FireWire) support (JUJU alternative stack, experim? ?
  ? ?    <M>   Support for OHCI firewire host controllers                 ? ?
  ? ?    <M>   Support for storage devices (SBP-2 protocol driver)        ? ?
  ? ?    <M> IEEE 1394 (FireWire) support                                 ? ?
  ? ?    ---   Subsystem Options                                          ? ?
  ? ?    [ ]   Excessive debugging output                                 ? ?
...
  ?                    <Select>    < Exit >    < Help >                     ?
  ???????????????????????????????????????????????????????????????????????????

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Applies to -mm after patch "firewire: mark fw-core as experimental".

 drivers/Kconfig          |    2 --
 drivers/firewire/Kconfig |    5 +----
 drivers/ieee1394/Kconfig |    2 ++
 3 files changed, 3 insertions(+), 6 deletions(-)


Index: linux/drivers/Kconfig
===================================================================
--- linux.orig/drivers/Kconfig	2006-12-28 15:28:34.000000000 +0100
+++ linux/drivers/Kconfig	2006-12-31 16:40:19.000000000 +0100
@@ -30,8 +30,6 @@ source "drivers/md/Kconfig"
 
 source "drivers/message/fusion/Kconfig"
 
-source "drivers/firewire/Kconfig"
-
 source "drivers/ieee1394/Kconfig"
 
 source "drivers/message/i2o/Kconfig"
Index: linux/drivers/firewire/Kconfig
===================================================================
--- linux.orig/drivers/firewire/Kconfig	2006-12-28 16:21:47.000000000 +0100
+++ linux/drivers/firewire/Kconfig	2006-12-31 17:08:34.000000000 +0100
@@ -1,8 +1,6 @@
 # -*- shell-script -*-
 
-menu "IEEE 1394 (FireWire) support (JUJU alternative stack)"
-
-comment "This is an EXPERIMENTAL set of alternative FireWire drivers."
+comment "An alternative FireWire stack is available with EXPERIMENTAL=y"
 	depends on EXPERIMENTAL=n
 
 config FW
@@ -47,4 +45,3 @@ config FW_SBP2
 	  You should also enable support for disks, CD-ROMs, etc. in the SCSI
 	  configuration section.
 
-endmenu
Index: linux/drivers/ieee1394/Kconfig
===================================================================
--- linux.orig/drivers/ieee1394/Kconfig	2006-12-06 21:34:52.000000000 +0100
+++ linux/drivers/ieee1394/Kconfig	2006-12-31 16:41:43.000000000 +0100
@@ -2,6 +2,8 @@
 
 menu "IEEE 1394 (FireWire) support"
 
+source "drivers/firewire/Kconfig"
+
 config IEEE1394
 	tristate "IEEE 1394 (FireWire) support"
 	depends on PCI || BROKEN


-- 
Stefan Richter
-=====-=-==- ==-- =====
http://arcgraph.de/sr/




