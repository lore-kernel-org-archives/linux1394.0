Message-ID: <4308440D.1030901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: connecting two linux boxes with firewire
References: <17160.11321.601780.451363@cargo.ozlabs.ibm.com>
In-Reply-To: <17160.11321.601780.451363@cargo.ozlabs.ibm.com>
Content-Type: multipart/mixed;
 boundary="------------050100000403060801030104"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 21 02:07:05 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Paul Mackerras <paulus@samba.org>

This is a multi-part message in MIME format.
--------------050100000403060801030104
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Paul Mackerras wrote:
[...]
> On the G5 I get:
> 
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Error parsing configrom for node 0-01:1023
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> 
> over and over again.  On the G4 powerbook I turned on the verbose
> debugging, and there I get the messages listed below.
> 
> It seems strange that the firewire stack would complain about the
> other node not being 1394a-2000 compliant, when it's the same
> implementation on both ends.
> 
> Before I dive into the code, is it obvious to someone what the problem
> is?  Both machines can talk to a hard disk over firewire quite
> happily.

"Current remote IRM is not 1394a-2000 compliant" actually means the 
remote IRM is not 1394a compliant or the read transaction which checks 
compliance could not be completed.

[...]
> Aug 21 14:46:02 dorrigo kernel: ieee1394: send packet 100: ffc10140 ffc0ffff f0000234
[...]
> Aug 21 14:46:02 dorrigo kernel: ohci1394: fw-host0: Packet sent to node 1 tcode=0x4 tLabel=0 ack=0x3 spd=0 data=0x00000000 ctx=0
> Aug 21 14:46:02 dorrigo kernel: ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
[...]

Here the G5 is IRM (because it is contender and happened to get the 
highest node ID during bus reset). G4 tries to read whether G5 is 1394a 
compliant. The request ends with a packet event code of 0x3 which means 
evt_missing_ack = "A subaction gap was detected before an ack arrived or 
the received ack had a parity error."

G4 assumes G5 is not compliant and tries to become root node and IRM itself.

A missing ack is a lowlevel problem. avt_missing_ack is also the cause 
for the "Error parsing configrom for node..." messages in your log. It's 
a bit strange that the G4 and G5 work separately with a FireWire 
harddisk though. What if you connect G4--harddisk--G5?

However the missing ack is only one half of the problem. The other one 
is that our code gets stuck in a reset loop. We have a loop counter that 
should prevent it. However it seems G4 and G5 take turns resetting the 
bus XOR being IRM. This leads to the loop counter flipping between 1 and 
0 but never being counted up to the limit of 5. The attached patch might 
fix that.

Furthermore it is possible to suppress our (slightly buggy) IRM code by 
"modprobe ieee1394 disable_irm=1" before any other 1394 driver is loaded.
-- 
Stefan Richter
-=====-=-=-= =--- =-=-=
http://arcgraph.de/sr/

--------------050100000403060801030104
Content-Type: text/x-patch;
 name="nodemgr_reset_cycles.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="nodemgr_reset_cycles.diff"

--- a/drivers/ieee1394/nodemgr.c.orig	2005-08-21 10:46:32.000000000 +0200
+++ a/drivers/ieee1394/nodemgr.c	2005-08-21 10:55:45.000000000 +0200
@@ -1566,7 +1566,8 @@ static int nodemgr_host_thread(void *__h
 			continue;
 		}
 
-		reset_cycles = 0;
+		if (generation == get_hpsb_generation(host))
+			reset_cycles = 0;
 
 		/* This actually does the full probe, with sysfs
 		 * registration. */

--------------050100000403060801030104--



