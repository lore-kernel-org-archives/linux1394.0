From: Jim Radford <radford@indigita.com>
Subject: [PATCH] ohci1394 calls selfid_complete twice
Message-ID: <20030307192657.GA12445@control2.indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 11:28:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All,

The current linux-2.4 branch calls hpsb_selfid_complete twice.  This
is clearly a cut-and-paste bug.  After a buss reset it leads to
erroneous reconnect attempts right after logging in.  This is not
present in the 2.5 trunk.

-Jim


Index: ohci1394.c
===================================================================
--- ohci1394.c  (revision 818)
+++ ohci1394.c  (working copy)
@@ -347,9 +347,6 @@
        }

        DBGMSG(ohci->id, "SelfID complete");
-
-       hpsb_selfid_complete(host, phyid, isroot);
-
        return;
 }




