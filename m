Message-ID: <44AD0CAF.2080800@s5r6.in-berlin.de>
Date: Thu, 06 Jul 2006 15:14:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: on patch "update pmac32_defconfig"
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anton Blanchard <anton@samba.org>
Cc: linux1394-devel@lists.sourceforge.net

> [POWERPC] update pmac32_defconfig
>     
>     Some updates to the pmac32_defconfig to make it more useful:
...
>     - Disable eth1394, I doubt any has that hardware and it has a nasty
>       habit of auto loading first and skewing network device numbering
...

Just a short comment: Anybody who has a FireWire controller has the
hardware; eth1394 is just IPv4 over IEEE 1394 (RFC 2734), thus in itself
hardware-independent. You are right though that the current method to
insert eth1394 is too inflexible: The ieee1394 base driver has hardwired
entries for RFC 2734 capability (if configured for that) which cause
autoloading of eth1394 if a FireWire host adapter is present. Instead,
an init script or the user should load eth1394, and eth1394 should
insert the RFC 2734 entries into ieee1394. (If we implement that, the
old behaviour should stay as an option though.)
-- 
Stefan Richter
-=====-=-==- -=== --==-
http://arcgraph.de/sr/



