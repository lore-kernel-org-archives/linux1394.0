Message-ID: <3DD4FAD8.1030508@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Fix for hanging ohci driver
Content-Type: multipart/mixed;
 boundary="------------010406080603020102050703"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 05:49:01 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------010406080603020102050703
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

I was able to track down some of the hangs I experienced on my machine 
(thanks to Linux Kernel Crash Dumps).

I found on problem in ohci1394.c (a fix is attached). That problem 
occurred, when I had a bus reset storm in my network (some broken device 
that generated bus resets a a very high frequency). Therefore the 
corresponding interrupt handler was called very often. This interrupt 
handler has two "mdelay(1)", which last much longer than the time 
between the bus resets. Therefore the PC only executes interrupt 
handlers (which sleep) and all userspace processes starve. As a 
consequence it seems, that the PC hang up (in fact it is just very busy).

The solution is, that interrupt handlers should not sleep. So in my 
patch the first of the two mdelays  was just elminated. If the iDValid 
flag is not set, that indicates, that a new bus reset occurred (that is 
at least my interpretation of the ohci specification). Therefore it does 
not make sense sleep, because the interrupt handler will be invoked 
anyway after the new selfid phase is finished.
Does everybody agree or is there a situation, in which we need that 
sleep? If we need it, we would have to find another mechanism to sleep 
_outside_ the interrupt handler.

I am not sure, if we need the second sleep (in line 1933). For now I 
just commented it out. If we need that sleep before the three 
reg_writes, we should move that block from the interrupt handler to 
somewhere else. If it stays in the interrupt handler (which I would 
consider to be no good idea), it should at least be done only, if the 
node id was valid to avoid it in the case of bus reset storms.

I will have a look, if I can find a similar problem in pcilynx.c.

I also found some evidence for a problem in raw1394.c, but unforunately 
I was not yet able to work out the bug. My machine hung (after heavy bus 
reset storms and isochronous traffic), when I killed a userspace 
application (gscanbus) with SIGTERM. Accordung to the dump, I was able 
to generate, it was executing the loop from line 2358 to line 2375 (that 
is in function raw1394_release). So I presume, that for some reason that 
loop did not terminate and therefore the syscall to close caused an 
endless loop in kernel mode, which in turn caused all other usermode 
processes to starve.
Maybe sombody else can recognize a problem.
I have two questions about that sequence:
1) Why do we use down_interruptible instead of down? We do have to clean 
up the request lists, before the close sys request may return; so we 
cannot kill the process anyway, without cleaning up this. And probably, 
we should check the return value of down_interruptible.
2) I think, we have to down the semaphore before each request we remove 
from the req_complete list, haven't we?

Manfred

--------------010406080603020102050703
Content-Type: text/plain;
 name="ohci1394.c.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="ohci1394.c.diff"

Index: ohci1394.c
===================================================================
--- ohci1394.c
+++ .svn/tmp/ohci1394.c.62556.00001.tmp	Fri Nov 15 13:50:51 2002
@@ -1876,13 +1876,6 @@
 		if (host->in_bus_reset) {
 			node_id = reg_read(ohci, OHCI1394_NodeID); 
 
-			/* If our nodeid is not valid, give a msec delay
-			 * to let it settle in and try again.  */
-			if (!(node_id & 0x80000000)) {
-				mdelay(1);
-				node_id = reg_read(ohci, OHCI1394_NodeID);
-			}
-
 			if (node_id & 0x80000000) { /* NodeID valid */
 				phyid =  node_id & 0x0000003f;
 				isroot = (node_id & 0x40000000) != 0;
@@ -1897,7 +1890,8 @@
 			} else {
 				PRINT(KERN_ERR, ohci->id, 
 				      "SelfID interrupt received, but "
-				      "NodeID is not valid: %08X",
+				      "NodeID is not valid (probably "
+				      "a new bus reset occurred): %08X",
 				      node_id);
 			}
 
@@ -1930,7 +1924,7 @@
 		 * delay is required.
 		 */
 		if (phys_dma) {
-			mdelay(1);
+//			mdelay(1);
 			reg_write(ohci,OHCI1394_PhyReqFilterHiSet,
 				  0xffffffff);
 			reg_write(ohci,OHCI1394_PhyReqFilterLoSet,

--------------010406080603020102050703--




