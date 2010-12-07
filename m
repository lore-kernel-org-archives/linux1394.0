Date: Tue, 7 Dec 2010 15:35:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/6] firewire: ohci: properly clear posted write errors
Message-ID: <20101207153525.09e73029@stein>
In-Reply-To: <4CFDFFAA.9090705@ladisch.de>
References: <4CF4A639.2020405@ladisch.de> <4CF4A6B0.8040203@ladisch.de>
	<20101205135634.10014953@stein> <4CFCAA86.7060508@ladisch.de>
	<20101206170853.4616bb59@stein> <4CFDFFAA.9090705@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 07 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > On Dec 06 Clemens Ladisch wrote:
> > > Anyway, it would be a good idea to actually _use_ the error information
> > > to tell the SBP driver that its data is corrupted.
> > 
> > Which alas becomes guesswork on a controller which does not implement
> > PostedWriteAddress.
> 
> Such a controller, if spec-compliant, wouldn't do posted writes:
> | A Host Controller implementation may support any number of physical
> | posted writes. However, for each physical posted write, there shall be
> | an error reporting register

Oh, right.  Section 3.3.3 is even more explicit about
PostedWriteAddress being mandatory if there is any write posting
support at all.  (The section you quoted differentiates between
internal error reporting registers and the software facing registers.)

> > correlation of sourceID with bus generation may turn out to be an
> > exercise in fuzzy logic.
> 
> The buffer memory address is guaranteed to be unique.  And if that
> buffer was already completed by the driver, there is nothing we could do
> about it later anyway.

OK, the affected request can be identified by walking through each
logical unit, each ORB, each SG element.  (The status FIFO can be
affected too, in which case the SCSI request would time out currently.)

> > BTW, Google does not find bug reports with firewire-ohci's "PCI posted
> > write error" message.  It does find some reports with ohci1394's
> > "physical posted write error" which was added in kernel 2.6.17,
> > released June 2006.  But from a few quick looks, they all look like
> > MMIO problems, IRQ routing problems etc., not like actual posted write
> > failures.
> 
> Posted writes wouldn't fail because of temporarily unavailable bandwidth;
> this is what the buffers are for.  An error would imply something like
> a PCI target abort from the memory controller, which could, in theory,
> only happen when the address in the ORB became corrupted, or when the
> buffer wasn't mapped correctly in the IOMMU.  So poisoning that single
> buffer and retrying it turns out not to be a good idea, because there
> is likely to be a worse error elsewhere.

OK.
-- 
Stefan Richter
-=====-==-=- ==-- --===
http://arcgraph.de/sr/



