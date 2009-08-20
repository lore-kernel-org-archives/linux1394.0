Message-ID: <4A8C9720.8060909@s5r6.in-berlin.de>
Date: Thu, 20 Aug 2009 02:21:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PCIe support
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
	<4A81EE75.9030904@s5r6.in-berlin.de>
	<AFEA3942-6CC1-4118-A4ED-DD8109248D7A@mhlabs.com>
	<4A8BE9A9.2050501@s5r6.in-berlin.de>
	<55D5AF73-87CD-4A6F-B626-5213B3D73DC4@mhlabs.com>
	<4A8C7815.1020208@s5r6.in-berlin.de>
	<A2CC56CB-63A8-4206-87A8-9EF1CAF53AAF@mhlabs.com>
In-Reply-To: <A2CC56CB-63A8-4206-87A8-9EF1CAF53AAF@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> So the Write speed is much lower than the read speed. That's consistent 
> with the PCIe bridge slowing things down (based upon my results).

The data transfer within a SCSI/ SBP-2 read transaction consists of lots 
of IEEE 1394 write transactions with the target (disk) as requester and 
initiator (PC, or theoretically a 3rd node) as responder.

Vice versa, data transfer within an SBP-2 write transaction consists of 
lots of 1394 read transactions, target requesting and initiator responding.

Therefore, there are two reasons why SBP-2 read transactions are faster:

1. The 1394 write transactions to the physical response unit of an 
OHCI-1394 controller are performed as unified transactions, consisting 
only of a request packet (with payload) + ack packet.  1394 read 
transactions can only be performed as split transactions or concatenated 
transactions, consisting of request packet, ack packet, response packet 
(with payload), and ack packet.  So, the 1394 protocol overhead is 
smaller with SBP-2 read transactions (considerably smaller in case of an 
unoptimized 1394a bus, not so much in case of an optimized 1394a bus or 
in case of a 1394b bus with BOSS arbitration instead of gap based 
arbitration.  I did some math a while ago, alas not for split 
transactions with optimized gap count: 
http://marc.info/?l=linux1394-devel&m=109128028930225).

2. 1394 write requests to the physical response unit of an OHCI-1394 
controller are ack'ed immediately when received and put into a receive 
FIFO.  I.e. the 1394-side transaction is already finished before the 
PCI-side transaction from OHCI-1394 controller to host memory is even 
started.  1394 read requests are harder to optimize:  If the SBP-2 
target is not sophisticated enough to pile up several pending 
transactions with overlap, latency of host memory access would reduce 
throughput.  I have no idea how well current SBP-2 target chips optimize 
for this.

> But you seem to get about 15% - 50% better write performance that I am 
> seeing so perhaps there is still some tuning of the bridge parameters 
> that could be done.
> 
> Would you mind sending me the output of
> 
> sudo lspci -xxx
> 
> for the "PCI bridge: Texas Instruments XIO2000(A)/XIO2200 PCI 
> Express-to-PCI Bridge" device? Maybe i can extract the differences in 
> bridge configuration.

Well, whatever it means:  :-)

02:00.0 PCI bridge: Texas Instruments XIO2000(A)/XIO2200(A) PCI 
Express-to-PCI Bridge (rev 03)
00: 4c 10 31 82 16 01 10 00 03 00 04 06 10 00 01 00
10: 00 00 00 00 00 00 00 00 02 03 03 40 f1 01 80 22
20: 40 fb 40 fb f1 ff 01 00 00 00 00 00 00 00 00 00
30: 00 00 00 00 50 00 00 00 00 00 00 00 ff 00 03 00
40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
50: 01 60 02 06 00 00 40 00 00 00 00 00 00 00 00 00
60: 05 80 88 00 00 00 00 00 00 00 00 00 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
80: 0d 90 00 00 78 56 34 12 00 00 00 00 00 00 00 00
90: 10 00 71 00 02 00 64 00 00 28 1a 00 11 0c 00 00
a0: 40 00 11 10 00 00 00 00 00 00 00 00 00 00 00 00
b0: 00 00 00 08 00 00 ff 00 00 00 00 00 00 00 00 00
c0: 40 00 00 02 9c 02 00 00 00 60 00 00 00 00 00 00
d0: 78 56 34 12 00 00 00 82 00 00 00 00 40 00 00 00
e0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
f0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00


-- 
Stefan Richter
-=====-==--= =--- =-=--
http://arcgraph.de/sr/



