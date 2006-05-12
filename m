Message-ID: <4464F3AE.2040504@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: ieee1394 broken on Fujitsu FR-V architecture
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 12 13:54:59 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: linux1394-devel@lists.sourceforge.net

Hi Al,

the patch "broken on frv..." from January 19, part of 
git-viro-bird-frv.patch in the current -mm, adds the following to 
drivers/ieee1394/Kconfig:
@@ -4,7 +4,7 @@ menu "IEEE 1394 (FireWire) support"

  config IEEE1394
  	tristate "IEEE 1394 (FireWire) support"
-	depends on PCI || BROKEN
+	depends on (PCI || BROKEN) && (BROKEN || !FRV)
  	select NET
  	help
  	  IEEE 1394 describes a high performance serial bus, which is also

What is the actual culprit for the breakage? Thanks,
-- 
Stefan Richter
-=====-=-==- -=-= -==--
http://arcgraph.de/sr/



