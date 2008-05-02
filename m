Message-ID: <481B5DBF.7020604@s5r6.in-berlin.de>
Date: Fri, 02 May 2008 20:30:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: blacklist dualbuffer for TSB43AB22A
	on ASUS boards
References: <tkrat.f5c7b5be9496fcdd@s5r6.in-berlin.de>
In-Reply-To: <tkrat.f5c7b5be9496fcdd@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote:
> According to https://bugzilla.redhat.com/show_bug.cgi?id=435550 the
> TI TSB43AB22A on an ASUSTeK M2NPV-VM motherboard does not work in
> dual-buffer mode with dvgrab, but does so in packet-per-buffer mode.
...
> (subject to retesting by the reporter)

The reporter found that dual-buffer actually works if memory is reduced 
to 2GB.  So there is a DMA mapping/ IOMMU related problem between kernel 
and board somewhere.  Patch withdrawn.
-- 
Stefan Richter
-=====-==--- -=-= ---=-
http://arcgraph.de/sr/



