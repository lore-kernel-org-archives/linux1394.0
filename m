Message-Id: <200210200217.g9K2HHEu004233@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: rev 617 broken for kernel 2.4.19 + libraw access
In-Reply-To: <20021020015322.GA497@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 19:18:04 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 19 Oct, Ben Collins wrote:
> I'm showing this aswell. What I can tell you is that sbp2 works fine for
> me though. Please test with my r620 checkin (fixes the sem_getcount
> problem), so you can see the tlable count per node please.

I already fetched 619, which indeed compiles fine on 2.4.19.
The raw1394 problem remains. Here is a strace of testlibraw:

  open("/dev/raw1394", O_RDWR) = 3
  [...]
  write(3, "\3\0\0\0\0\0\0\0\0\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
  read(3, "\3\0\0\0\0\0\0\0\1\0\300\377\1\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
  write(1, "using first card found: 1 nodes "..., 64) = 64
  write(1, "\ndoing transactions with custom "..., 44) = 44
  write(1, "trying to send read request to n"..., 41) = 41
  write(3, "d\0\0\0\0\0\0\0\0\0\0\0\1\0\0\0\4\0\0\0\0\2\0\360\377\377"..., 52) = 52
  read(3, 

The last read(), which is a request to the only present node 0,
never returns.

> When I saw the problem, I had one tlabel out on my host node (node 00),
> and yes, killing gscanbus locked my machine.

$ cat /proc/bus/ieee1394/devices 
Node[00:1023]  GUID[00d0f5200800613d]:
  Vendor ID   : `Linux OHCI-1394' [0x00004c]
  Capabilities: 0x0083c0
  Free tlabels: 63
  Bus Options :
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(1024) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 1
    Nodes active    : 1
    SelfIDs received: 1
    Irm ID          : [00:1023]
    BusMgr ID       : [00:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : yes
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/




