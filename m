Subject: Re: A question for the rawiso and OHCI experts
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030430184133.A4716@morpheus>
References: <1051740977.589.3352.camel@stevek> 
	<20030430184133.A4716@morpheus>
Message-Id: <1051747647.589.3413.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 17:08:12 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-04-30 at 15:41, Dan Maas wrote:
> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> > A responds to ARP request also via GASP format packet.  The problem is
> > that Box B reports "ohci1394_0: IR DMA error - OHCI error code 0x10"
> > repeated 7 times in a row.  When the iso data handler in eth1394 wakes
> > up, hpsb_iso_n_ready() reports that 8 packets a ready to be read when in
> > reality only, one packet was received.
> 
> Yes, that 0x10 error is puzzling. I admit that the error paths in

I figured out the event code = 0x10 thing.  A very small blurb in the
OHCI spec says that software is responsible for clearing xferstatus in
the descriptor block when receiving via packet-per-buffer mode.  The
small patch below should fix it.  You'll probably want to verify that
this patch doesn't break buffer fill mode.

Patch for trunk:
Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 915)
+++ ohci1394.c	(working copy)
@@ -1505,6 +1505,7 @@
 	   so disable branch and enable interrupt */
 	next->branchAddress = 0;
 	next->control |= cpu_to_le32(3 << 20);
+	next->status = cpu_to_le32(recv->buf_stride);
 
 	/* link prev to next */	
 	prev->branchAddress = cpu_to_le32(dma_prog_region_offset_to_bus(&recv->prog,


Patch for branches/linux-2.4:
Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 915)
+++ ohci1394.c	(working copy)
@@ -1514,6 +1514,7 @@
 	   so disable branch and enable interrupt */
 	next->branchAddress = 0;
 	next->control |= cpu_to_le32(3 << 20);
+	next->status = cpu_to_le32(recv->buf_stride);
 
 	/* link prev to next */	
 	prev->branchAddress = cpu_to_le32(dma_prog_region_offset_to_bus(&recv->prog,





> ohci_iso_recv_*_task() are not well-tested. In fact it looks like the
> code will continue to parse the received packet even if the status is
> not 0x11, which might explain the strange packet readiness and invalid
> addresses you are seeing.

Perhaps throwing a continue or break statement in there so that the loop
either goes to the next descriptor or bails out immediately would be
safer.

> 
> I am not sure what the best action to take would be after a DMA
> error. However, it's almost certainly a bad idea to parse the packet
> as if nothing is wrong... I would try changing the code so that it
> stops parsing packets, and returns from the interrupt handler
> immediately. The application should see the "overflow" flag, and use
> that as a cue to stop and re-start the DMA context. (it may be a good
> idea to add a separate "interrupt error" / "buffer completion error"
> flag so that applications can distinguish between buffer overflows and
> more serious errors).

Perhaps when an error occurs, check to see if the context is dead.  If
so, then it will need to be restarted.  If not, maybe try to continue
on.  


> > Also, does anyone know what problems may be caused if a packet's data
> > buffer crosses a page boundary when sending it via async transmit?
> 
> I don't know about the async code, but the rawiso transmit support in
> ohci1394 currently does not allow a packet to cross a page
> boundary. (if you try to queue a page-crossing packet, you'll get an
> error). This limitation can be removed fairly easily though - you just
> need to use two DMA descriptors, one for each piece of the packet that
> lies on a separate page. dv1394 includes the code to do this; you can
> look there for an example.

I kind figured that might be the answer.  The AT context is limited to a
maximum of 5 DMA descriptors which could all get used up for a single
packet if/when S3200 chips become available (16K packet not page aligned
would span 5 pages).  The IT context control code should probably also
be updated because S800 iso packets can be as large as 8K (S3200 packets
can be as large as 32K which could span 9 DMA descriptors for a single
packet).

Thanks again.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




