Subject: Re: [patch] rawiso buffer leak - take 2
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42886B37.4030405@joow.be>
References: <EDA0386667E99A4CAC673109B023D2B65E12F0@exnswn2-syd.nexus.csiro.au>
	 <42886B37.4030405@joow.be>
Message-Id: <1116268130.5555.14.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 11:36:26 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Keith.Bengston@csiro.au, linux1394-devel@lists.sourceforge.net

ditto. It will quite painful to touch it up. Despite the fact the
content encoding is quoted-printable, there are no soft breaks; only
hard breaks.

On Mon, 2005-05-16 at 11:43 +0200, Pieter Palmers wrote:
> Can you resend this patch as an attachment, because I experience 
> wordwrapping and other translation issues here.
> 
> thx,
> 
> P
> 
> Keith.Bengston@csiro.au wrote:
> 
> >This patch fixes a memory leak with the circular buffers used to hold
> >incoming Isochronous packets from an OHCI interface. The problem exists
> >both with the 2.4 and 2.6 kernels as the code is almost identical, and
> >although the patch is for the 2.6 kernel, it can be applied with only a
> >tiny bit of manual effort to the 2.4 kernel too. Apologies for the
> >previous dud version of this patch - the code I tested and the version I
> >submitted were different. 
> >
> >The symptom is that an application using libraw1394 to receive Iso
> >packets simply stops receiving them after a while, and the application
> >has to be restarted to continue reception. Some machines show no sign of
> >this problem, possibly because they have large buffers which take a very
> >long time to leak away, or maybe they do not have enough interrupt
> >activity to trigger it.
> >
> >The problem is that when the IsoReceive packet queue overflows, the code
> >in iso.c discards the packets. The normal lifecycle of buffer memory is 
> >(1) filled by incoming DMA context, interrupt generated when kernel
> >block full
> >(2) Individual packets within a block are located and added to IsoRx
> >queue
> >(3) Application deals with queued IsoRx packets
> >(4) When application has finished with the data, the packet memory is
> >released and available for use by the DMA context.  
> >Since the discarded packets aren't queued at step 2, they never reach
> >step 4, their memory is never reclaimed, and the circular buffer
> >gradually leaks away.
> >
> >It isn't good to immediately release the packet memory associated with a
> >discarded packet, because releasing a packet before the currently queued
> >packets have been processed will allow the DMA to overwrite the queued
> >packets before the application gets them. Result: corrupt data, though
> >memory would not leak.
> >
> >This patch accumulates the number of bytes associated with discarded
> >packets, and then releases that memory by pretending the memory was one
> >giant packet. To be sure it doesn't release the memory at the wrong
> >time, it waits until the  IsoRx queue is empty, as this guarantees that
> >there are no prior packets. You can see that the queue must eventually
> >be empty - the extreme case is that the queue stays "not empty" for a
> >long time and eventually all the buffer memory leaks. At that point
> >incoming DMA will stop (no buffer space), all the queued packets will be
> >dealt with, the patch code will find no packets in the queue and will
> >return all the memory to the buffer, and DMA will restart.
> >
> >The patch touches the computation of padding for the packets, removing
> >the calculation in the routine which releases packets. It can do this
> >because the queueing routine calculates padded sizes, and the releasing
> >routine does not have to re-do the calculation.
> >
> >One subtlety with the existing code that caused me grief is that the
> >hpsb_iso_packet_info data structure is defined both in iso.h and
> >raw1394.h, and used by libraw1394. (This is noted in raw1394.h, but not
> >in iso.h which is where I wanted to make a change.) So strictly
> >speaking, changes to "struct hpsb_iso_packet_info" need to be reflected
> >in "struct raw1394_iso_packet_info", and libraw1394 needs to be
> >recompiled if they are changed. I have opted for a shortcut that doesn't
> >break libraw1394, as you'll see noted in the code, but the potential for
> >confusion is high.
> >
> >The patch was tested with a 2.4 kernel for a week, with a 2.6 kernel for
> >3 days, on a machine which seems to produce a constant stream of buffer
> >overflows (for whatever reason). In both cases there were 5 simultaneous
> >25Mbit DV streams being captured, and the arguments to
> >raw1394_iso_recv_init() were changed to reduce the size of the kernel
> >circular buffer to 31 kernel blocks (124kbytes) in order to make the
> >leak obvious quickly. Without the patch, libraw1394 stopped delivering
> >packets after overnight testing. With the patch it continued working
> >till the test was stopped. 
> >
> >Signed-off-by: Keith Bengston <keith.bengston@csiro.au>
> >
> >diff -Naurp ieee1394vanilla/iso.c ieee1394/iso.c
> >--- ieee1394vanilla/iso.c	2004-04-06 02:13:16.000000000 +1000
> >+++ ieee1394/iso.c	2005-05-03 14:07:53.000000000 +1000
> >@@ -106,6 +106,7 @@ static struct hpsb_iso* hpsb_iso_common_
> > 	}
> > 
> > 	atomic_set(&iso->overflows, 0);
> >+	iso->bytes_discarded = 0;
> > 	iso->flags = 0;
> > 	iso->prebuffer = 0;
> > 
> >@@ -395,7 +396,7 @@ void hpsb_iso_packet_sent(struct hpsb_is
> > }
> > 
> > void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16
> >len,
> >-			      u16 cycle, u8 channel, u8 tag, u8 sy)
> >+			      u16 total_len, u16 cycle, u8 channel, u8
> >tag, u8 sy)
> > {
> > 	unsigned long flags;
> > 	spin_lock_irqsave(&iso->lock, flags);
> >@@ -403,10 +404,13 @@ void hpsb_iso_packet_received(struct hps
> > 	if (iso->n_ready_packets == iso->buf_packets) {
> > 		/* overflow! */
> > 		atomic_inc(&iso->overflows);
> >+		/* Record size of this discarded packet */
> >+		iso->bytes_discarded += total_len;
> > 	} else {
> > 		struct hpsb_iso_packet_info *info =
> >&iso->infos[iso->pkt_dma];
> > 		info->offset = offset;
> > 		info->len = len;
> >+		info->total_len = total_len;
> > 		info->cycle = cycle;
> > 		info->channel = channel;
> > 		info->tag = tag;
> >@@ -437,6 +441,17 @@ int hpsb_iso_recv_release_packets(struct
> > 
> > 		iso->first_packet = (iso->first_packet+1) %
> >iso->buf_packets;
> > 		iso->n_ready_packets--;
> >+
> >+		/* release memory from packets discarded when queue was
> >full  */
> >+		if(iso->n_ready_packets == 0){ /* Release only after all
> >prior packets handled */
> >+			if(iso->bytes_discarded != 0){
> >+				struct hpsb_iso_packet_info inf;
> >+				inf.total_len = iso->bytes_discarded; 
> >+				iso->host->driver->isoctl(iso,
> >RECV_RELEASE
> >+							, (unsigned
> >long) &inf);
> >+				iso->bytes_discarded = 0;
> >+			}
> >+		}
> > 	}
> > 	spin_unlock_irqrestore(&iso->lock, flags);
> > 	return rv;
> >diff -Naurp ieee1394vanilla/iso.h ieee1394/iso.h
> >--- ieee1394vanilla/iso.h	2003-12-09 02:22:45.000000000 +1100
> >+++ ieee1394/iso.h	2005-05-03 14:07:53.000000000 +1000
> >@@ -47,6 +47,13 @@ struct hpsb_iso_packet_info {
> > 	/* 2-bit 'tag' and 4-bit 'sy' fields of the isochronous header
> >*/
> > 	__u8 tag;
> > 	__u8 sy;
> >+
> >+	/* length in bytes of the packet including header/trailer.
> >+         * MUST be at structure end, since the first part of this
> >structure is also 
> >+         * defined in raw1394.h (i.e. struct raw1394_iso_packet_info),
> >is copied to 
> >+         * userspace and is accessed there through libraw1394. 
> >+         */
> >+	__u16 total_len;
> > };
> > 
> > enum hpsb_iso_type { HPSB_ISO_RECV = 0, HPSB_ISO_XMIT = 1 };
> >@@ -111,6 +118,9 @@ struct hpsb_iso {
> > 	/* how many times the buffer has overflowed or underflowed */
> > 	atomic_t overflows;
> > 
> >+	/* Current number of bytes lost in discarded packets */
> >+	int bytes_discarded;
> >+
> > 	/* private flags to track initialization progress */
> > #define HPSB_ISO_DRIVER_INIT     (1<<0)
> > #define HPSB_ISO_DRIVER_STARTED  (1<<1)
> >@@ -193,7 +203,7 @@ void hpsb_iso_packet_sent(struct hpsb_is
> > 
> > /* call after a packet has been received (interrupt context OK) */
> > void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16
> >len,
> >-			      u16 cycle, u8 channel, u8 tag, u8 sy);
> >+			      u16 total_len, u16 cycle, u8 channel, u8
> >tag, u8 sy);
> > 
> > /* call to wake waiting processes after buffer space has opened up. */
> > void hpsb_iso_wake(struct hpsb_iso *iso);
> >diff -Naurp ieee1394vanilla/ohci1394.c ieee1394/ohci1394.c
> >--- ieee1394vanilla/ohci1394.c	2005-04-22 06:48:11.000000000 +1000
> >+++ ieee1394/ohci1394.c	2005-05-03 14:11:25.000000000 +1000
> >@@ -1566,6 +1566,9 @@ static void ohci_iso_recv_release_block(
> > 
> > 	struct dma_cmd *next = &recv->block[next_i];
> > 	struct dma_cmd *prev = &recv->block[prev_i];
> >+	
> >+	if( (block < 0) || (block > recv->nblocks)) /* ignore
> >out-of-range requests */
> >+		return;
> > 
> > 	/* 'next' becomes the new end of the DMA chain,
> > 	   so disable branch and enable interrupt */
> >@@ -1593,19 +1596,8 @@ static void ohci_iso_recv_release_block(
> > static void ohci_iso_recv_bufferfill_release(struct ohci_iso_recv
> >*recv,
> > 					     struct hpsb_iso_packet_info
> >*info)
> > {
> >-	int len;
> >-
> > 	/* release the memory where the packet was */
> >-	len = info->len;
> >-
> >-	/* add the wasted space for padding to 4 bytes */
> >-	if (len % 4)
> >-		len += 4 - (len % 4);
> >-
> >-	/* add 8 bytes for the OHCI DMA data format overhead */
> >-	len += 8;
> >-
> >-	recv->released_bytes += len;
> >+	recv->released_bytes += info->total_len;
> > 
> > 	/* have we released enough memory for one block? */
> > 	while (recv->released_bytes > recv->buf_stride) {
> >@@ -1637,7 +1629,7 @@ static void ohci_iso_recv_bufferfill_par
> > 		/* note: packet layout is as shown in section 10.6.1.1
> >of the OHCI spec */
> > 
> > 		unsigned int offset;
> >-		unsigned short len, cycle;
> >+		unsigned short len, cycle, total_len;
> > 		unsigned char channel, tag, sy;
> > 
> > 		unsigned char *p = iso->data_buf.kvirt;
> >@@ -1688,9 +1680,11 @@ static void ohci_iso_recv_bufferfill_par
> > 		/* advance to xferStatus/timeStamp */
> > 		recv->dma_offset += len;
> > 
> >+		total_len = len + 8; /* 8 bytes header+trailer in OHCI
> >packet */
> > 		/* payload is padded to 4 bytes */
> > 		if (len % 4) {
> > 			recv->dma_offset += 4 - (len%4);
> >+			total_len += 4 - (len%4);
> > 		}
> > 
> > 		/* check for wrap-around */
> >@@ -1724,7 +1718,7 @@ static void ohci_iso_recv_bufferfill_par
> > 			recv->dma_offset -=
> >recv->buf_stride*recv->nblocks;
> > 		}
> > 
> >-		hpsb_iso_packet_received(iso, offset, len, cycle,
> >channel, tag, sy);
> >+		hpsb_iso_packet_received(iso, offset, len, total_len,
> >cycle, channel, tag, sy);
> > 	}
> > 
> > 	if (wake)
> >@@ -1850,7 +1844,8 @@ static void ohci_iso_recv_packetperbuf_t
> > 			tag = hdr[5] >> 6;
> > 			sy = hdr[4] & 0xF;
> > 
> >-			hpsb_iso_packet_received(iso, offset,
> >packet_len, cycle, channel, tag, sy);
> >+			hpsb_iso_packet_received(iso, offset,
> >packet_len, 
> >+					recv->buf_stride, cycle,
> >channel, tag, sy);
> > 		}
> > 
> > 		/* reset the DMA descriptor */
> >
> >
> >-------------------------------------------------------
> >This SF.Net email is sponsored by Oracle Space Sweepstakes
> >Want to be the first software developer in space?
> >Enter now for the Oracle Space Sweepstakes!
> >http://ads.osdn.com/?ad_ids93&alloc_id281&op=click
> >_______________________________________________
> >mailing list linux1394-devel@lists.sourceforge.net
> >https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> >  
> >
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by Oracle Space Sweepstakes
> Want to be the first software developer in space?
> Enter now for the Oracle Space Sweepstakes!
> http://ads.osdn.com/?ad_id=7393&alloc_id=16281&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




