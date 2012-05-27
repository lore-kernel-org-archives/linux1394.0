Date: Sun, 27 May 2012 12:51:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: core: allocate the low memory region
Message-ID: <20120527125107.08c50bb0@stein>
In-Reply-To: <4FBE6FDA.4040308@ladisch.de>
References: <4FBE6FB1.8000904@ladisch.de>
	<4FBE6FDA.4040308@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net

On May 24 Clemens Ladisch wrote:
> Prevent userspace applications from allocating low memory address
> ranges.  Otherwise, if some application happens to allocate such
> a range and intends for a remote node to access it, and if that node
> also implements SBP-2 (which will become more likely with the upcoming
> SBP-2 target support), these accesses would be routed by the physical
> DMA unit to some wrong memory address.

This and "[PATCH 1/2] firewire: core: make address handler length 64 bits"
have been pushed to linux1394.git.
-- 
Stefan Richter
-=====-===-- -=-= ==-==
http://arcgraph.de/sr/

