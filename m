Message-ID: <476463F9.2050902@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 00:32:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for DMA
	descriptors
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
In-Reply-To: <1197665906.27951.26.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Previously, the fw-ohci driver used fixed-length buffers for storing
> descriptors for isochronous receive DMA programs.  If an application
> (such as libdc1394) generated a DMA program that was too large, fw-ohci
> would reach the limit of its fixed-sized buffer and return an error to
> userspace.
> 
> This patch replaces the fixed-length ring-buffer with a linked-list of
> page-sized buffers.  Additional buffers can be dynamically allocated and
> appended to the list when necessary.  For a particular context, buffers
> are kept around after use and reused as necessary, so there is no
> allocation taking place after the DMA program is generated for the first
> time.

OK, I tested it now with coriander and with dvgrab.  I did not encounter
any regression.  On the other hand, I also didn't encounter the issue of
too large DMA programs yet.

> In addition, the buffers it uses are coherent for DMA so there is no
> syncing required before and after writes.  This syncing wasn't properly
> done in the previous version of the code.

That's OK with me, and I believe we need to do the same for AR contexts.
ar_context_add_page accesses AR buffers right after it DMA mapped it
which is not guaranteed to work everywhere.

I haven't had a detailed look at the patch yet.  Did you watch out for
pitfalls WRT ordering of memory accesses?  Potential concurrency issues
during list accesses?

Also, there are a few whitespace deviations from the canonical coding
style.  You can catch those with linux/scripts/checkpatch.pl.  (This
script is sometimes wrong.)  I have a habit of doing minor whitespace
adjustments on my own though before I commit to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-=== ==-- -====
http://arcgraph.de/sr/



