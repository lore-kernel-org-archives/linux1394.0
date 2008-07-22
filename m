From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: TSB43AB22/A dualbuffer workaround
Date: Tue, 22 Jul 2008 18:11:26 -0400
References: <tkrat.6a555e76ba524e73@s5r6.in-berlin.de>
In-Reply-To: <tkrat.6a555e76ba524e73@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200807221811.26653.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Tuesday 22 July 2008 12:41:10 pm Stefan Richter wrote:
> Isochronous reception in dualbuffer is reportedly broken with
> TI TSB43AB22A on x86-64.  Descriptor addresses above 2G have been
> determined as the trigger:
> https://bugzilla.redhat.com/show_bug.cgi?id=435550
>
> Two fixes are possible:
>   - pci_set_consistent_dma_mask(pdev, DMA_31BIT_MASK);
>     at least when IR descriptors are allocated, or
>   - simply don't use dualbuffer.
> This fix implements the latter workaround.
>
> But we keep using dualbuffer on x86-32 which won't give us highmen (and
> thus physical addresses outside the 31bit range) in coherent DMA memory
> allocations.  Right now we could for example also whitelist PPC32, but
> DMA mapping implementation details are expected to change there.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Still hoping we can get some confirmation of a chipset bug or a fix from TI 
for this controller, but in the interim, this seems to be the most reasonable 
route to go right now.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



