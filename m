Date: Sun, 7 Nov 2010 00:23:49 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
In-Reply-To: <tkrat.18b9f67ac78dcbea@s5r6.in-berlin.de>
Message-ID: <tkrat.276aeae22ec60090@s5r6.in-berlin.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<tkrat.18b9f67ac78dcbea@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  6 Nov, Stefan Richter wrote:
> Then I tried an XIO2213A card in the AMD PC (again the Intel PC as peer)
> and got 243 times "failed: 12" i.e. RCODE_BUSY and 81 times "failed: 10"
> i.e. RCODE_SEND_ERROR during ftp transfer of a >500 MB large file from
> XIO2213A to FW323.

i.e.
(test 1) 243x "failed: 12",  81x "failed: 10"  = 324x

Without the netif_stop/wake_queue change:
(test 2) 470x "failed: 12", 111x "failed: 10"  = 581x
(test 3) 477x "failed: 12",  75x "failed: 10"  = 552x

Again with the change:
(test 4) 228x "failed: 12", 112x "failed: 10"  = 340x

Speed varied too much between all those test to discern any speed
difference with or without the change.

When transferring from FW343 to XIO2213A /without/ the change on the PC
with FW343, I sometimes get a few 12 and 10, and sometimes none at all.
Strange.  (I don't get any /with/ the change on the FW343.  I suspect
that throughput is a little bit lower with the change than without in
the FW343->XIO2213A scenario.)
-- 
Stefan Richter
-=====-==-=- =-== --===
http://arcgraph.de/sr/




