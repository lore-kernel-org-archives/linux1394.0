Message-ID: <32872.4.4.25.4.1055646388.squirrel@www.osdl.org>
Subject: 2.5.71 gcc warning looks like trouble
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 20:07:08 2003
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

drivers/ieee1394/eth1394.c: In function `ether1394_tx':
drivers/ieee1394/eth1394.c:1424: warning: `ptask' might be used uninitialized
in this function


and then <ptask> is used at label fail: even though it might be
uninitialized or it may be NULL.

~Randy






