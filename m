From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: libraw1394 release coming
Message-ID: <20030714194208.A23547@morpheus>
References: <10944.1058164317@www48.gmx.net> <20030714133254.GJ450@phunnypharm.org> <"from bcollins"@debian.org> <20030714172021.A23163@morpheus>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="Dxnq1zWXvFF0Q93v"
Content-Disposition: inline
In-Reply-To: <20030714172021.A23163@morpheus>; from dmaas@maasdigital.com on Mon, Jul 14, 2003 at 05:20:21PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 14 16:43:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: a.neundorf-work@gmx.net, linux1394-devel@lists.sourceforge.net

--Dxnq1zWXvFF0Q93v
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Attached is a manually hacked-up patch for this. It may need tweaking
but it should be obvious how to apply.

> Alex's RECV_FLUSH patch still needs to go into libraw1394 also. The
> addition of raw1304_iso_recv_flush() is fine. Please do not commit the
> other parts dealing with dma_mode, since I am still working on that
> code.

Regards,
Dan

--Dxnq1zWXvFF0Q93v
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="alex-recv-flush.diff"

diff -bup trunk/src/ieee1394-ioctl.h trunk.patched/src/ieee1394-ioctl.h
--- trunk/src/ieee1394-ioctl.h	Sat Feb 22 05:31:28 2003
+++ trunk.patched/src/ieee1394-ioctl.h	Tue Jul  8 09:58:23 2003
@@ -100,6 +100,9 @@
 	_IOW ('#', 0x27, struct raw1394_iso_packets)
 #define RAW1394_IOC_ISO_XMIT_SYNC		\
 	_IO  ('#', 0x28)
+#define RAW1394_IOC_ISO_RECV_FLUSH	\
+	_IO ('#', 0x29)
+
 
 
 #endif /* __IEEE1394_IOCTL_H */
diff -bup trunk/src/iso.c trunk.patched/src/iso.c
--- trunk/src/iso.c	Sat Feb 22 05:31:28 2003
+++ trunk.patched/src/iso.c	Tue Jul  8 10:05:44 2003
@@ -262,6 +265,24 @@ int raw1394_iso_recv_listen_channel(raw1
 
 	return ioctl(handle->fd, RAW1394_IOC_ISO_RECV_LISTEN_CHANNEL, channel);
 }
+
+/** raw1394_iso_recv_flush - if you specified an irq_interval >1 in iso_recv_init, you won't
+ be notified for every single iso packet, but for groups of them. Now e.g. if irq_interval
+ is 100, and you were just notified about iso packets and after them only 20 more
+ packets arrived, no notification will be generated (20 < 100). In the case that
+ you know that there should be more packets at this moment, you can call this
+ function and all iso packets which are already received by the kernel will
+ be flushed out to user space.
+ */
+int raw1394_iso_recv_flush(raw1394handle_t handle)
+{
+	if(handle->iso_mode != ISO_RECV) {
+		errno = EINVAL;
+		return -1;
+	}
+	return ioctl(handle->fd, RAW1394_IOC_ISO_RECV_FLUSH, 0);
+}
+
 
 /**
  * raw1394_iso_recv_unlisten_channel - stop listening  to a specific channel in multi-channel mode
--- trunk/src/raw1394.h	Sat Feb 22 05:31:28 2003
+++ trunk.patched/src/raw1394.h	Tue Jul  8 10:07:40 2003
@@ -118,6 +126,7 @@ int raw1394_iso_multichannel_recv_init(r
 				       unsigned int max_packet_size,
 				       int irq_interval);
 
+int raw1394_iso_recv_flush(raw1394handle_t handle);
 /* listen/unlisten on a specific channel (multi-channel mode ONLY) */	
 int raw1394_iso_recv_listen_channel(raw1394handle_t handle, unsigned char channel);
 int raw1394_iso_recv_unlisten_channel(raw1394handle_t handle, unsigned char channel);

--Dxnq1zWXvFF0Q93v--



