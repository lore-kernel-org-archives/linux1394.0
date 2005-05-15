content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: [patch] rawiso buffer leak - take 2
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E12F0@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 15 17:18:48 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch fixes a memory leak with the circular buffers used to hold
incoming Isochronous packets from an OHCI interface. The problem exists
both with the 2.4 and 2.6 kernels as the code is almost identical, and
although the patch is for the 2.6 kernel, it can be applied with only a
tiny bit of manual effort to the 2.4 kernel too. Apologies for the
previous dud version of this patch - the code I tested and the version I
submitted were different.=20

The symptom is that an application using libraw1394 to receive Iso
packets simply stops receiving them after a while, and the application
has to be restarted to continue reception. Some machines show no sign of
this problem, possibly because they have large buffers which take a very
long time to leak away, or maybe they do not have enough interrupt
activity to trigger it.

The problem is that when the IsoReceive packet queue overflows, the code
in iso.c discards the packets. The normal lifecycle of buffer memory is=20
(1) filled by incoming DMA context, interrupt generated when kernel
block full
(2) Individual packets within a block are located and added to IsoRx
queue
(3) Application deals with queued IsoRx packets
(4) When application has finished with the data, the packet memory is
released and available for use by the DMA context.=20=20
Since the discarded packets aren't queued at step 2, they never reach
step 4, their memory is never reclaimed, and the circular buffer
gradually leaks away.

It isn't good to immediately release the packet memory associated with a
discarded packet, because releasing a packet before the currently queued
packets have been processed will allow the DMA to overwrite the queued
packets before the application gets them. Result: corrupt data, though
memory would not leak.

This patch accumulates the number of bytes associated with discarded
packets, and then releases that memory by pretending the memory was one
giant packet. To be sure it doesn't release the memory at the wrong
time, it waits until the  IsoRx queue is empty, as this guarantees that
there are no prior packets. You can see that the queue must eventually
be empty - the extreme case is that the queue stays "not empty" for a
long time and eventually all the buffer memory leaks. At that point
incoming DMA will stop (no buffer space), all the queued packets will be
dealt with, the patch code will find no packets in the queue and will
return all the memory to the buffer, and DMA will restart.

The patch touches the computation of padding for the packets, removing
the calculation in the routine which releases packets. It can do this
because the queueing routine calculates padded sizes, and the releasing
routine does not have to re-do the calculation.

One subtlety with the existing code that caused me grief is that the
hpsb_iso_packet_info data structure is defined both in iso.h and
raw1394.h, and used by libraw1394. (This is noted in raw1394.h, but not
in iso.h which is where I wanted to make a change.) So strictly
speaking, changes to "struct hpsb_iso_packet_info" need to be reflected
in "struct raw1394_iso_packet_info", and libraw1394 needs to be
recompiled if they are changed. I have opted for a shortcut that doesn't
break libraw1394, as you'll see noted in the code, but the potential for
confusion is high.

The patch was tested with a 2.4 kernel for a week, with a 2.6 kernel for
3 days, on a machine which seems to produce a constant stream of buffer
overflows (for whatever reason). In both cases there were 5 simultaneous
25Mbit DV streams being captured, and the arguments to
raw1394_iso_recv_init() were changed to reduce the size of the kernel
circular buffer to 31 kernel blocks (124kbytes) in order to make the
leak obvious quickly. Without the patch, libraw1394 stopped delivering
packets after overnight testing. With the patch it continued working
till the test was stopped.=20

Signed-off-by: Keith Bengston <keith.bengston@csiro.au>

diff -Naurp ieee1394vanilla/iso.c ieee1394/iso.c
--- ieee1394vanilla/iso.c	2004-04-06 02:13:16.000000000 +1000
+++ ieee1394/iso.c	2005-05-03 14:07:53.000000000 +1000
@@ -106,6 +106,7 @@ static struct hpsb_iso* hpsb_iso_common_
 	}
=20
 	atomic_set(&iso->overflows, 0);
+	iso->bytes_discarded =3D 0;
 	iso->flags =3D 0;
 	iso->prebuffer =3D 0;
=20
@@ -395,7 +396,7 @@ void hpsb_iso_packet_sent(struct hpsb_is
 }
=20
 void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16
len,
-			      u16 cycle, u8 channel, u8 tag, u8 sy)
+			      u16 total_len, u16 cycle, u8 channel, u8
tag, u8 sy)
 {
 	unsigned long flags;
 	spin_lock_irqsave(&iso->lock, flags);
@@ -403,10 +404,13 @@ void hpsb_iso_packet_received(struct hps
 	if (iso->n_ready_packets =3D=3D iso->buf_packets) {
 		/* overflow! */
 		atomic_inc(&iso->overflows);
+		/* Record size of this discarded packet */
+		iso->bytes_discarded +=3D total_len;
 	} else {
 		struct hpsb_iso_packet_info *info =3D
&iso->infos[iso->pkt_dma];
 		info->offset =3D offset;
 		info->len =3D len;
+		info->total_len =3D total_len;
 		info->cycle =3D cycle;
 		info->channel =3D channel;
 		info->tag =3D tag;
@@ -437,6 +441,17 @@ int hpsb_iso_recv_release_packets(struct
=20
 		iso->first_packet =3D (iso->first_packet+1) %
iso->buf_packets;
 		iso->n_ready_packets--;
+
+		/* release memory from packets discarded when queue was
full  */
+		if(iso->n_ready_packets =3D=3D 0){ /* Release only after all
prior packets handled */
+			if(iso->bytes_discarded !=3D 0){
+				struct hpsb_iso_packet_info inf;
+				inf.total_len =3D iso->bytes_discarded;=20
+				iso->host->driver->isoctl(iso,
RECV_RELEASE
+							, (unsigned
long) &inf);
+				iso->bytes_discarded =3D 0;
+			}
+		}
 	}
 	spin_unlock_irqrestore(&iso->lock, flags);
 	return rv;
diff -Naurp ieee1394vanilla/iso.h ieee1394/iso.h
--- ieee1394vanilla/iso.h	2003-12-09 02:22:45.000000000 +1100
+++ ieee1394/iso.h	2005-05-03 14:07:53.000000000 +1000
@@ -47,6 +47,13 @@ struct hpsb_iso_packet_info {
 	/* 2-bit 'tag' and 4-bit 'sy' fields of the isochronous header
*/
 	__u8 tag;
 	__u8 sy;
+
+	/* length in bytes of the packet including header/trailer.
+         * MUST be at structure end, since the first part of this
structure is also=20
+         * defined in raw1394.h (i.e. struct raw1394_iso_packet_info),
is copied to=20
+         * userspace and is accessed there through libraw1394.=20
+         */
+	__u16 total_len;
 };
=20
 enum hpsb_iso_type { HPSB_ISO_RECV =3D 0, HPSB_ISO_XMIT =3D 1 };
@@ -111,6 +118,9 @@ struct hpsb_iso {
 	/* how many times the buffer has overflowed or underflowed */
 	atomic_t overflows;
=20
+	/* Current number of bytes lost in discarded packets */
+	int bytes_discarded;
+
 	/* private flags to track initialization progress */
 #define HPSB_ISO_DRIVER_INIT     (1<<0)
 #define HPSB_ISO_DRIVER_STARTED  (1<<1)
@@ -193,7 +203,7 @@ void hpsb_iso_packet_sent(struct hpsb_is
=20
 /* call after a packet has been received (interrupt context OK) */
 void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16
len,
-			      u16 cycle, u8 channel, u8 tag, u8 sy);
+			      u16 total_len, u16 cycle, u8 channel, u8
tag, u8 sy);
=20
 /* call to wake waiting processes after buffer space has opened up. */
 void hpsb_iso_wake(struct hpsb_iso *iso);
diff -Naurp ieee1394vanilla/ohci1394.c ieee1394/ohci1394.c
--- ieee1394vanilla/ohci1394.c	2005-04-22 06:48:11.000000000 +1000
+++ ieee1394/ohci1394.c	2005-05-03 14:11:25.000000000 +1000
@@ -1566,6 +1566,9 @@ static void ohci_iso_recv_release_block(
=20
 	struct dma_cmd *next =3D &recv->block[next_i];
 	struct dma_cmd *prev =3D &recv->block[prev_i];
+=09
+	if( (block < 0) || (block > recv->nblocks)) /* ignore
out-of-range requests */
+		return;
=20
 	/* 'next' becomes the new end of the DMA chain,
 	   so disable branch and enable interrupt */
@@ -1593,19 +1596,8 @@ static void ohci_iso_recv_release_block(
 static void ohci_iso_recv_bufferfill_release(struct ohci_iso_recv
*recv,
 					     struct hpsb_iso_packet_info
*info)
 {
-	int len;
-
 	/* release the memory where the packet was */
-	len =3D info->len;
-
-	/* add the wasted space for padding to 4 bytes */
-	if (len % 4)
-		len +=3D 4 - (len % 4);
-
-	/* add 8 bytes for the OHCI DMA data format overhead */
-	len +=3D 8;
-
-	recv->released_bytes +=3D len;
+	recv->released_bytes +=3D info->total_len;
=20
 	/* have we released enough memory for one block? */
 	while (recv->released_bytes > recv->buf_stride) {
@@ -1637,7 +1629,7 @@ static void ohci_iso_recv_bufferfill_par
 		/* note: packet layout is as shown in section 10.6.1.1
of the OHCI spec */
=20
 		unsigned int offset;
-		unsigned short len, cycle;
+		unsigned short len, cycle, total_len;
 		unsigned char channel, tag, sy;
=20
 		unsigned char *p =3D iso->data_buf.kvirt;
@@ -1688,9 +1680,11 @@ static void ohci_iso_recv_bufferfill_par
 		/* advance to xferStatus/timeStamp */
 		recv->dma_offset +=3D len;
=20
+		total_len =3D len + 8; /* 8 bytes header+trailer in OHCI
packet */
 		/* payload is padded to 4 bytes */
 		if (len % 4) {
 			recv->dma_offset +=3D 4 - (len%4);
+			total_len +=3D 4 - (len%4);
 		}
=20
 		/* check for wrap-around */
@@ -1724,7 +1718,7 @@ static void ohci_iso_recv_bufferfill_par
 			recv->dma_offset -=3D
recv->buf_stride*recv->nblocks;
 		}
=20
-		hpsb_iso_packet_received(iso, offset, len, cycle,
channel, tag, sy);
+		hpsb_iso_packet_received(iso, offset, len, total_len,
cycle, channel, tag, sy);
 	}
=20
 	if (wake)
@@ -1850,7 +1844,8 @@ static void ohci_iso_recv_packetperbuf_t
 			tag =3D hdr[5] >> 6;
 			sy =3D hdr[4] & 0xF;
=20
-			hpsb_iso_packet_received(iso, offset,
packet_len, cycle, channel, tag, sy);
+			hpsb_iso_packet_received(iso, offset,
packet_len,=20
+					recv->buf_stride, cycle,
channel, tag, sy);
 		}
=20
 		/* reset the DMA descriptor */



