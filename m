From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 4004] New: kernel can't detect ipod
Message-Id: <20050107102833.4684e5cf.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  7 10:29:27 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Fri, 7 Jan 2005 07:55:03 -0800
From: bugme-daemon@osdl.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 4004] New: kernel can't detect ipod


http://bugme.osdl.org/show_bug.cgi?id=4004

           Summary: kernel can't detect ipod
    Kernel Version: 2.6.10-ac4
            Status: NEW
          Severity: normal
             Owner: bcollins@debian.org
         Submitter: ganadist@chollian.net


Distribution:Gentoo Linux
Hardware Environment:Athlon 2500+ nforce2 (use ohci1394 module)
Software Environment:
Problem Description:
when pluggin ipod at 1394 port, kernel can't detect ipod,
kernel message says like this.

ieee1394: Node added: ID:BUS[0-01:1023]  GUID[000a270002573bda]
ieee1394: The root node is not cycle master capable; selecting a new root node
and resetting...
ohci1394: fw-host0: SelfID received outside of bus reset sequence
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023

so i modified nodemgr_do_irm_duties() in drivers/ieee1394/nodemgr.c 

                if (ne && ne->busopt.cmc)
                        hpsb_send_phy_config(host, root_node, -1);
#if 0
                 else {
                     HPSB_DEBUG(...
                     ... blah blah
                     return 0;
                 }
#endif

after load modified ieee1394.ko, kernel  can detect ipod right now.

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



