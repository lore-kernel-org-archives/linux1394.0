Date: Wed, 1 Apr 2015 20:39:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [FFADO-devel] Libraw1394
Message-ID: <20150401203931.522b2342@kant>
In-Reply-To: <551BA686.8090609@ladisch.de>
References: <CAG-GW+dxopdLYQzvuyak7tk7DyGaZgurubts9SicaOLocJmnjw@mail.gmail.com>
	<551BA686.8090609@ladisch.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ivan de Meillon <idemeillon@gmail.com>
Cc: ffado-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On Apr 01 Clemens Ladisch wrote:
> Ivan de Meillon wrote:
> > I hope you guy's could possibly enlighten me as i am trying to use
> > multichannel receive (raw1394_iso_multichannel_recv_init) via with
> > libraw1394 (2.1.0) and the juju stack 3.10.49
> 
> This is how libraw1394 2.1.0 implements it:
> 
>      int fw_iso_multichannel_recv_init(fw_handle_t handle,
> 				       raw1394_iso_recv_handler_t handler,
> 				       unsigned int buf_packets,
> 				       unsigned int max_packet_size,
> 				       int irq_interval)
>      {
> 	     /* FIXME: gah */
> 	     errno = ENOSYS;
> 	     return -1;
>      }
> 
> > but i get segmentation fault when i try to execute the command
> > raw1394_iso_recv_start.
> 
> Then I guess you did not check return codes.
> 
> 
> You have to use the kernel API directly.
> See firewire-cdev.h.

I have a branch in my local libraw1394 git repo which contains almost half
of the multichannel reception code.  What's missing in there is actual
processing of the reception buffer, as indicated by a comment.


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date: Tue, 3 Aug 2010 09:36:13 +0200
Subject: [PATCH] (unfinished) Implement multichannel reception on firewire backend

Not-yet-signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw-iso.c | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++----------
 src/fw.h     |  1 +
 2 files changed, 83 insertions(+), 15 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index c942669fc8ef..37736d6386d8 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -253,6 +253,41 @@ flush_recv_packets(raw1394handle_t handle,
 	return 0;
 }
 
+#ifdef FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL /* added in kernel 2.6.36 */
+static enum raw1394_iso_disposition
+flush_mc_recv_packets(raw1394handle_t handle,
+		      struct fw_cdev_event_iso_interrupt_mc *interrupt)
+{
+	fw_handle_t fwhandle = handle->mode.fw;
+	enum raw1394_iso_disposition d;
+	quadlet_t header, *p, *end;
+	unsigned int len, cycle;
+	unsigned char channel, tag, sy;
+
+	d = RAW1394_ISO_OK;
+
+	/**** IMPLEMENT ME: iterate over buffer, call recv_handler ****/
+
+	switch (d) {
+	case RAW1394_ISO_OK:
+	case RAW1394_ISO_DEFER:
+	default:
+		break;
+
+	case RAW1394_ISO_ERROR:
+		return -1;
+
+	case RAW1394_ISO_STOP:
+		fw_iso_stop(fwhandle);
+		return 0;
+	}
+
+	queue_recv_packets(fwhandle);
+
+	return 0;
+}
+#endif /* defined(FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL) */
+
 int fw_iso_recv_start(fw_handle_t handle, int start_on_cycle,
 			   int tag_mask, int sync)
 {
@@ -287,14 +322,15 @@ static int handle_iso_event(raw1394handle_t handle,
 		return -1;
 
 	interrupt = (struct fw_cdev_event_iso_interrupt *) fwhandle->buffer;
-	if (interrupt->type != FW_CDEV_EVENT_ISO_INTERRUPT)
-		return 0;
 
 	switch (fwhandle->iso.type) {
 	case FW_CDEV_ISO_CONTEXT_TRANSMIT:
 	{
 		int cycle;
 
+		if (interrupt->type != FW_CDEV_EVENT_ISO_INTERRUPT)
+			return 0;
+
 		fwhandle->iso.packet_count -= fwhandle->iso.irq_interval;
 
 		/* Check whether the ABI version provides iso tx timestamps. */
@@ -320,7 +356,18 @@ static int handle_iso_event(raw1394handle_t handle,
 		return queue_xmit_packets(handle, fwhandle->iso.buf_packets, cycle);
 	}
 	case FW_CDEV_ISO_CONTEXT_RECEIVE:
+		if (interrupt->type != FW_CDEV_EVENT_ISO_INTERRUPT)
+			return 0;
+
 		return flush_recv_packets(handle, interrupt);
+
+#ifdef FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL /* added in kernel 2.6.36 */
+	case FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+		if (interrupt->type != FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL)
+			return 0;
+
+		return flush_mc_recv_packets(handle, (void *)interrupt);
+#endif
 	default:
 		/* Doesn't happen. */
 		return -1;
@@ -444,6 +491,10 @@ iso_init(fw_handle_t handle, int type,
 	case FW_CDEV_ISO_CONTEXT_TRANSMIT:
 		prot = PROT_READ | PROT_WRITE;
 		break;
+
+#ifdef FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL /* added in kernel 2.6.36 */
+	case FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
+#endif
 	case FW_CDEV_ISO_CONTEXT_RECEIVE:
 		prot = PROT_READ;
 		break;
@@ -561,32 +612,48 @@ int fw_iso_multichannel_recv_init(fw_handle_t handle,
 				       unsigned int max_packet_size,
 				       int irq_interval)
 {
-	/* FIXME: gah */
+#ifdef FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL /* added in kernel 2.6.36 */
+	return iso_init(handle, FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL,
+			NULL, handler, buf_packets, max_packet_size,
+			0, 0, irq_interval);
+#else
 	errno = ENOSYS;
 	return -1;
+#endif /* defined(FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) */
 }
 
-int fw_iso_recv_listen_channel(fw_handle_t handle,
-				    unsigned char channel)
+int fw_iso_recv_set_channel_mask(fw_handle_t handle, u_int64_t mask)
 {
-	/* FIXME: multichannel */
+#ifdef FW_CDEV_IOC_SET_ISO_CHANNELS /* added in kernel 2.6.36 */
+	struct fw_cdev_set_iso_channels set_iso_channels;
+	int retval;
+
+	set_iso_channels.channels = mask;
+	set_iso_channels.handle   = handle->iso.kernel_handle;
+	retval = ioctl(handle->iso.fd,
+		       FW_CDEV_IOC_SET_ISO_CHANNELS, &set_iso_channels);
+	if (retval >= 0)
+		handle->iso.mc_rec_channels = mask;
+
+	return retval;
+#else
 	errno = ENOSYS;
 	return -1;
+#endif /* defined(FW_CDEV_IOC_SET_ISO_CHANNELS) */
 }
 
-int fw_iso_recv_unlisten_channel(fw_handle_t handle,
-				      unsigned char channel)
+int fw_iso_recv_listen_channel(fw_handle_t handle, unsigned char channel)
 {
-	/* FIXME: multichannel */
-	errno = ENOSYS;
-	return -1;
+	u_int64_t mask = handle->iso.mc_rec_channels | 1ULL << channel;
+
+	return fw_iso_recv_set_channel_mask(handle, mask);
 }
 
-int fw_iso_recv_set_channel_mask(fw_handle_t handle, u_int64_t mask)
+int fw_iso_recv_unlisten_channel(fw_handle_t handle, unsigned char channel)
 {
-	/* FIXME: multichannel */
-	errno = ENOSYS;
-	return -1;
+	u_int64_t mask = handle->iso.mc_rec_channels & ~(1ULL << channel);
+
+	return fw_iso_recv_set_channel_mask(handle, mask);
 }
 
 void fw_iso_stop(fw_handle_t handle)
diff --git a/src/fw.h b/src/fw.h
index bc374d56960a..abb5b44ff4ec 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -120,6 +120,7 @@ struct fw_handle {
 		int max_packet_size;
 		int prebuffer;
 		int start_on_cycle;
+		u_int64_t mc_rec_channels;
 		enum raw1394_iso_dma_recv_mode recv_mode;
 		enum { ISO_STOPPED, ISO_ACTIVE } state;
 		raw1394_iso_xmit_handler_t xmit_handler;

-- 
Stefan Richter
-=====-===== -=-- ----=
http://arcgraph.de/sr/



