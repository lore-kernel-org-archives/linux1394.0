Message-Id: <200210200136.g9K1aCEu001666@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: rev 617 broken for kernel 2.4.19 + libraw access
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 18:37:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I just compiled rev 617 drivers within a vanilla 2.4.19 kernel
(with an insignificant modification to in nodemgr.c mentioned
below).

The modules load fine as usual, but testlibraw and gscanbus come
to a halt early. Testlibraw prints
  trying to send read request to node 0... 
and sleeps forever. gscanbus does neither give any message to
stderr nor does it open its window before it hangs. ps l lists
them with WCHAN = down_i. An attempt to kill testlibraw or
gscanbus would hang the system now ([SysRq][b] is still
possible).

The tests were performed with an OHCI CardBus card and nothing
else attached to the 1394 bus. There are no irregular messages in
the syslog.

$ cat /proc/bus/ieee1394/devices 
Node[00:1023]  GUID[00d0f5200800613d]:
  Vendor ID   : `Linux OHCI-1394' [0x00004c]
  Capabilities: 0x0083c0
  Free tlabels: -1
  Bus Options :
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(1024) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 1
    Nodes active    : 1
    SelfIDs received: 1
    Backup tlabels  : -1
    Irm ID          : [00:1023]
    BusMgr ID       : [00:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : yes

Ignore the tlabels numbers. -1 is my constant to get rid of one
unresolved symbol, sem_getcount, which is nonexistent in 2.4.19.

I have not yet tested other high level drivers, with sbp2 being
the only candidate I have toys for.
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/




