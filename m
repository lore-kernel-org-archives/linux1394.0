Message-ID: <463E39C4.4080307@users.sourceforge.net>
Date: Sun, 06 May 2007 22:25:40 +0200
From: Manfred Weihs <mweihs@users.sourceforge.net>
MIME-Version: 1.0
Subject: libiec61883 fixes
Content-Type: multipart/mixed; boundary="------------040706060701010604040602"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>, krh@redhat.com

This is a multi-part message in MIME format.
--------------040706060701010604040602
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit

I played a bit around with libiec61883 trying to use the tool test-amdtp
to play audio on my Sony LISSA HiFi set.

I made the following changes (see the attached patch):

1) I made IEC 60958 conformant PCM data more standard compliant. In
particular, I correctly calculate parity and PAC code. This was the
major fix that was necessary to make the Sony LISSA HiFi set output my
streams.

2) I fixed the buffer variable in the fill_packet function to unsigned
char. The problem with (signed) char was that the compiler treats values
greater than 127 as negative and when it implicitly converts them to
(long) integers for the bit shifting operations, it sets all the more
significant bits (e. g. 0xa3 is converted to 0xffffffa3), which
obviously creates mess (i. e. noise in the speakers).

3) In case packets get dropped (e. g. due to high load), the algorithm
for generating SYT timestamps gets out of sync with the actual cycle
count. I introduced a new function iec61883_cip_resync that (similar to
iec61883_cip_init) resets some internal variables and synchronises the
SYT timestamp generation with the cycle count. This function is called
when dropped packets are detected. Unfortunately this turned out not to
be sufficient because after dropped packets the reported cycle count is
not correct. Therefore, I check whether the timestamps are in sync and
resynchronise if necessary.

4) I fixed some compiler warnings (mostly signedness issues) and removed
an unused field of a struct.

I propose that you integrate this patch into libiec61883. It makes
libiec61883 work with my hardware. You might consider changing the data
format in the example from IEC61883_AMDTP_FORMAT_RAW to
IEC61883_AMDTP_FORMAT_IEC958_PCM (as indicated by a comment). This is
the format required for my HiFi set, and perhaps it is generally the
more usual format.

Manfred

--------------040706060701010604040602
Content-Type: text/plain;
 name="libiec61883.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="libiec61883.diff"

Index: src/amdtp.c
===================================================================
--- src/amdtp.c	(Revision 75)
+++ src/amdtp.c	(Arbeitskopie)
@@ -115,6 +115,9 @@
 		amdtp->dimension = dimension;
 	}
 
+	// reset framecounter for IEC958 mode
+	amdtp->iec958_frame_count = 0;
+
 	amdtp->sample_format = sample_format;
 	amdtp->get_data = get_data;
 	amdtp->callback_data = callback_data;
@@ -143,14 +146,43 @@
 {
 	struct iec61883_amdtp *amdtp = raw1394_get_userdata (handle);
 	struct iec61883_packet *packet = (struct iec61883_packet *) data;
-	int nevents = iec61883_cip_fill_header (handle, &amdtp->cip, packet);
+	int nevents;
 	quadlet_t *event = (quadlet_t *) packet->data;
 	enum raw1394_iso_disposition result = RAW1394_ISO_OK;
 	int nsamples;
+	int diff_sync;
 	
 	assert (amdtp != NULL);
 	amdtp->total_dropped += dropped;
 
+	/* If packets got dropped, we have to resynchronize the generation
+	   of SYT timestamps. Otherwise the SYT timestamps would differ
+	   too much from current cycle time.
+	   Unfortunately, dropped does not tell us how many packets got
+	   got dropped. It just tells us that we lost packets.
+	   So the only thing we can do is restarting buffering and
+	   taking the current cycle count as reference. */
+	if (dropped) {
+//		fprintf(stdout,"dropped %d packets\n", dropped);
+		iec61883_cip_resync(&amdtp->cip, cycle);
+	}
+
+	/* The following lines should not be necessary. They check whether
+	   the SYT timestamp is in sync with the current cycle count. If
+	   we ran out of sync, we resynchronize.
+	   In principle, it should be sufficient to resynchronize after
+	   dropped packets. Unfortunately, it turned out that after a dropped
+	   packets event, the cycle number handed over to this handler is not
+	   correct (does not match the transmission cycle) for some time
+	   (obviously a bug in the kernel module). */
+	diff_sync = (amdtp->cip.cycle_count - cycle + 8000) % 8000;
+	if (diff_sync > 5) {
+//		fprintf(stdout, "lost sync, resynchronizing.\n");
+		iec61883_cip_resync(&amdtp->cip, cycle);
+	}
+
+	nevents = iec61883_cip_fill_header (handle, &amdtp->cip, packet);
+
 	if (nevents > 0) {
 		nsamples = nevents;
 	}
@@ -213,7 +245,14 @@
 					sample->validity = IEC60958_DATA_VALID;
 					if( i % 2 == 0 || amdtp->dimension == 1 ) {
 						/* even --> CHANNEL 1 */
-						sample->pac = IEC60958_PAC_M;
+						if( amdtp->iec958_frame_count == 0 )
+						{
+							sample->pac = IEC60958_PAC_B;
+						}
+						else
+						{	
+							sample->pac = IEC60958_PAC_M;
+						}
 					}
 					else {
 						/* Odd --> CHANNEL 2 */
@@ -221,8 +260,27 @@
 					}
 				}
 
-				/* The parity bit should be computed here... */
+				sample->ch_status = 0;
+				/* The parity bit is the xor of the sample bits and the channel 
+				   status info bit. */
+				int shift;
+				u_int32_t p;				
+				for (shift = 16, p = sample->data ^ sample->ch_status; shift > 0; shift >>= 1)
+				{				
+					p ^= (p >> shift);
+				}
+				sample->parity = p & 1;
+
 				event[i] = htonl (event[i]);
+				
+				// increase the IEC958 framecounter
+				if ((i % 2 == 1) || (amdtp->dimension == 1))
+				{
+					amdtp->iec958_frame_count++;
+					if (amdtp->iec958_frame_count >= 192) {
+						amdtp->iec958_frame_count = 0;
+					}
+				}
 			}
 		}
 		else {
Index: src/cip.c
===================================================================
--- src/cip.c	(Revision 75)
+++ src/cip.c	(Arbeitskopie)
@@ -89,7 +89,6 @@
 
   ptz->rate = rate;
   ptz->cycle_count = transfer_delay / 3072;
-  ptz->cycle_count2 = 0;
   ptz->format = format;
   ptz->fdf = fdf;
   ptz->mode = IEC61883_MODE_BLOCKING_EMPTY;
@@ -111,6 +110,19 @@
 		(transfer_delay % 3072) * ptz->rate, ptz->rate);
 }
 
+void
+iec61883_cip_resync(struct iec61883_cip *ptz, int cycle)
+{
+  const int transfer_delay = 9000;
+
+  ptz->cycle_count = cycle + (transfer_delay / 3072);
+  fraction_init(&ptz->cycle_offset,
+		(transfer_delay % 3072) * ptz->rate, ptz->rate);
+
+  fraction_init(&ptz->ready_samples, 0, 8000);
+  ptz->dbc = 0;
+}
+
 void 
 iec61883_cip_set_transmission_mode(struct iec61883_cip *ptz, int mode)
 {
@@ -172,8 +184,11 @@
 
     /* This next addition should be modulo 8000 (0x1f40),
      * but we only use the lower 4 bits of cycle_count, so
-     * we don't need the modulo. */
+     * we don't need the modulo. 
+     * However, in order to avoid unexpected effects on 
+     * other places, we do this modolo */
     ptz->cycle_count += ptz->cycle_offset.integer / 3072;
+    ptz->cycle_count %= 8000;
     ptz->cycle_offset.integer %= 3072;
   }
   else
Index: src/iec61883.h
===================================================================
--- src/iec61883.h	(Revision 75)
+++ src/iec61883.h	(Arbeitskopie)
@@ -88,11 +88,11 @@
  * 0 for success or -1 for failure
  */
 typedef int 
-(*iec61883_amdtp_recv_t) (iec61883_amdtp_t amdtp, char *data, int nsamples, 
+(*iec61883_amdtp_recv_t) (iec61883_amdtp_t amdtp, unsigned char *data, int nsamples, 
 	unsigned int dbc, unsigned int dropped, void *callback_data);
 
 typedef int 
-(*iec61883_amdtp_xmit_t) (iec61883_amdtp_t amdtp, char *data, int nevents, 
+(*iec61883_amdtp_xmit_t) (iec61883_amdtp_t amdtp, unsigned char *data, int nevents, 
 	unsigned int dbc, unsigned int dropped, void *callback_data);
 
 /**
Index: src/iec61883-private.h
===================================================================
--- src/iec61883-private.h	(Revision 75)
+++ src/iec61883-private.h	(Arbeitskopie)
@@ -142,7 +142,6 @@
 	struct iec61883_fraction samples_per_cycle;
 	int dbc, dbs;
 	int cycle_count;
-	int cycle_count2;
 	int mode;
 	int syt_interval;
 	int dimension;
@@ -154,6 +153,8 @@
 void
 iec61883_cip_init(struct iec61883_cip *cip, int format, int fdf,
 		int rate, int dbs, int syt_interval);
+void
+iec61883_cip_resync(struct iec61883_cip *ptz, int cycle);
 void 
 iec61883_cip_set_transmission_mode(struct iec61883_cip *ptz, int mode);
 
@@ -234,6 +235,7 @@
 	int rate;
 	int iec958_rate_code;
 	int sample_format;
+	int iec958_frame_count;
 	iec61883_amdtp_recv_t put_data;
 	iec61883_amdtp_xmit_t get_data;
 	void *callback_data;
Index: examples/test-amdtp.c
===================================================================
--- examples/test-amdtp.c	(Revision 75)
+++ examples/test-amdtp.c	(Arbeitskopie)
@@ -35,19 +35,19 @@
 	g_done = 1;
 }
 
-int fill_packet (iec61883_amdtp_t amdtp, char *data, int nevents,
+int fill_packet (iec61883_amdtp_t amdtp, unsigned char *data, int nevents,
 	unsigned int dbc, unsigned int dropped, void *callback_data)
 {
 	FILE *fp = (FILE *) callback_data;
 	static int total_packets = 0;
 	int nsamples = nevents * 2; // stereo 16bit PCM
-	char buffer [nsamples * 2];
+	unsigned char buffer [nsamples * 2];
 	
 	if (fread (buffer, 2, nsamples, fp) != nsamples) {
 		return -1;
 	} else {
 		// TODO: convert from additional formats (20 or 24-bits).
-		char *p = buffer;
+		unsigned char *p = buffer;
 		quadlet_t *event = (quadlet_t*) data;
 		int i;
 
@@ -67,7 +67,7 @@
 	return 0;
 }
 
-static int read_packet (iec61883_amdtp_t amdtp, char *data, int nsamples,
+static int read_packet (iec61883_amdtp_t amdtp, unsigned char *data, int nsamples,
 	unsigned int dbc, unsigned int dropped, void *callback_data)
 {
 	FILE *f = (FILE*) callback_data;
@@ -145,6 +145,7 @@
 	iec61883_amdtp_t amdtp;
 	
 	amdtp = iec61883_amdtp_xmit_init (handle, 44100, IEC61883_AMDTP_FORMAT_RAW,
+//	amdtp = iec61883_amdtp_xmit_init (handle, 44100, IEC61883_AMDTP_FORMAT_IEC958_PCM,
 		IEC61883_AMDTP_INPUT_LE16, IEC61883_MODE_BLOCKING_EMPTY, 2, fill_packet,
 		(void *)f );
 	
Index: examples/plugctl.c
===================================================================
--- examples/plugctl.c	(Revision 75)
+++ examples/plugctl.c	(Arbeitskopie)
@@ -300,7 +300,7 @@
 							result = iec61883_get_oPCRX (handle, node, &o_pcr, idx);
 							if (result < 0)
 								continue;
-							is_got_opcr[idx];
+							is_got_opcr[idx] = 1;
 						}
 						is_set_opcr[idx] = 1;
 						if (strcasecmp (attribute, "online") == 0) {
@@ -330,7 +330,7 @@
 							result = iec61883_get_iPCRX (handle, node, &i_pcr, idx);
 							if (result < 0)
 								continue;
-							is_got_ipcr[idx];
+							is_got_ipcr[idx] = 1;
 						}
 						is_set_ipcr[idx] = 1;
 						if (strcasecmp (attribute, "online") == 0) {

--------------040706060701010604040602--



