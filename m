Message-ID: <20040205223219.61401.qmail@web40605.mail.yahoo.com>
From: Vladimir Avdonin <vldmrrr@yahoo.com>
Subject: patch for config-rom-2.4/highlevel.c
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  5 14:33:13 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

This is to correct hpsb_unregister_addrspace failing because the host is not
saved in hpsb_register_addrspace.

Thanks

Vladimir

--- config-rom-2.4/highlevel.c  2004-02-05 15:57:32.000000000 -0600
+++ ../../UMAX/Prog/uclinux/Firewire/config-rom-2.4/highlevel.c 2004-02-04
17:46:49.000000000 -0600

@@ -395,6 +395,7 @@
         as->op = ops;
         as->start = start;
         as->end = end;
+         as->host = host;

         write_lock_irqsave(&addr_space_lock, flags);
         entry = host->addr_space.next;


__________________________________
Do you Yahoo!?
Yahoo! Finance: Get your refund fast by filing online.
http://taxes.yahoo.com/filing.html



