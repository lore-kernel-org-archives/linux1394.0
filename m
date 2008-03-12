From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: fw-ohci DMA mapping (was Re: Race between fw_send_request and
	fw_flush_transactions?)
Date: Wed, 12 Mar 2008 12:28:54 -0400
References: <200803080239.20048.jwilson@redhat.com>
	<200803120038.00488.jwilson@redhat.com>
	<47D7C35D.3030408@s5r6.in-berlin.de>
In-Reply-To: <47D7C35D.3030408@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803121228.54253.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net

On Wednesday 12 March 2008 07:49:49 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > On Tuesday 11 March 2008 11:33:01 pm David Moore wrote:
> >> If I'm not mistaken, it looks like ar_context_tasklet() is missing a
> >> call to dma_sync_single_for_cpu().
[...]
> A coherent allocation is IMO the way to go, at least for the context
> program.  Maybe the AR buffers could be split off and mapped with
> dma_map_single(..., DMA_FROM_DEVICE) but I don't know if this brings any
> benefits.
>
> > Thanks much for the pointer! Been digging around all over the place the
> > past few days trying to figure out why I was having such issues...
>
> Here I have to apologize.  I noticed the very same bug long ago in
> fw-sbp2 (CPU accessing DMA buffers after they were mapped for the PCI
> device/ before they were synced for the CPU) and fixed it there.  Also I
> became aware of this AR DMA bug in fw-ohci when David submitted his
> patch "Dynamically allocate buffers for DMA descriptors" for isochronous
> contexts (which also touched the AT contexts).  I should have attempted
> to fix the AR DMA bug right away, or I should have at least opened a
> bugzilla entry, like I often do for bugs which I suspect won't be fixed
> right away.
>
> So, if I had made a note of this bug and if I had known that your
> non-working laptop is EM64T, I might have been able to save you a lot of
> time.  :-(

No worries. I probably lost a bit of hair, but I like a good puzzle. :)

> Also, since David fixed a similar problem in video1394 more than a year
> ago we knew that we can't afford sloppy programming in this regard
> anymore even on commodity hardware.
>
> > I'll probably submit this as a formal patch tomorrow, if it passes
> > initial muster and testing.
> >
> > Here's the current diff:
>
> Thanks for working on this.

No problem. New diff that also replaces the corresponding dma_unmap_single() 
with dma_free_coherent() coming after a bit more testing and some lunch...

Also, this investigation led me to look at some other memory allocation bits, 
and I noticed that at_context_queue_packet() is missing a sync call as well, 
which *could* account for panics we've seen in handle_at_packet(), so I've 
got a follow-up patch for that coming too (after I test it out a bit on a box 
where I was constantly hitting the panic).

-- 
Jarod Wilson
jwilson@redhat.com



