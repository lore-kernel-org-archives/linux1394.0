Date: Sun, 11 Jan 2009 22:46:48 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 3/3] Iso reception: Use packet timestamps in juju
	ABI v2
In-Reply-To: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
Message-ID: <tkrat.bf3256df56a35b19@s5r6.in-berlin.de>
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

In the firewire-cdev ABI v1, the kernel exported only the timestamp
of interrupt packets.  libraw1394 estimated the cycle of all packets
between interrupt packets by continuously incrementing the cycle.

In v2 of the ABI, we can obtain an accurate timestamp of each packet
as provided by the OHCI controller.  AFAIU, this is also what you got
from raw1394/ ohci1394.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

I only quickly tested that there is no regression in dvgrab and kino.

 src/fw-iso.c |   16 +++++++++++++---
 1 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index a87259b..f81cb9f 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -151,12 +151,17 @@ int fw_iso_xmit_start(raw1394handle_t handle, int start_on_cycle,
 	return 0;
 }
 
+static inline int recv_header_length(fw_handle_t handle)
+{
+	return handle->abi_version >= 2 ? 8 : 4;
+}
+
 static int
 queue_recv_packets(fw_handle_t handle)
 {
 	while (handle->iso.packet_count <= handle->iso.buf_packets)
-		queue_packet(handle, handle->iso.max_packet_size, 4, 0, 0);
-
+		queue_packet(handle, handle->iso.max_packet_size,
+			     recv_header_length(handle), 0, 0);
 	return 0;
 }
  
@@ -169,9 +174,11 @@ flush_recv_packets(raw1394handle_t handle,
 	quadlet_t header, *p, *end;
 	unsigned int len, cycle, dropped;
 	unsigned char channel, tag, sy;
+	int header_has_timestamp;
 
 	p = interrupt->header;
 	end = (void *) interrupt->header + interrupt->header_length;
+	header_has_timestamp = fwhandle->abi_version >= 2;
 	cycle = interrupt->cycle;
 	dropped = 0;
 	d = RAW1394_ISO_OK;
@@ -183,6 +190,9 @@ flush_recv_packets(raw1394handle_t handle,
 		channel = (header >> 8) & 0x3f;
 		sy = header & 0x0f;
 
+		if (header_has_timestamp)
+			cycle = be32_to_cpu(*p++) & 0x1fff;
+
 		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
 					     channel, tag, sy, cycle, dropped);
 		if (d != RAW1394_ISO_OK)
@@ -430,7 +440,7 @@ iso_init(fw_handle_t handle, int type,
 	create.type = type;
 	create.channel = channel;
 	create.speed = speed;
-	create.header_size = 4;
+	create.header_size = recv_header_length(handle);
 
 	retval = ioctl(handle->iso.fd,
 		       FW_CDEV_IOC_CREATE_ISO_CONTEXT, &create);
-- 
1.6.0.6


-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/




