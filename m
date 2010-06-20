Date: Sun, 20 Jun 2010 23:05:16 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 2/4] Rename a few kernel ABI testing helpers.
In-Reply-To: <tkrat.36a6d832c9b47414@s5r6.in-berlin.de>
Message-ID: <tkrat.480d42674cd53208@s5r6.in-berlin.de>
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
	<tkrat.36a6d832c9b47414@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Use more uniform names along the lines of abi_has_some_feature(...).

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw-iso.c |   15 ++++++++++-----
 src/fw.c     |    8 ++++----
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index f798c77..c942669 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -156,9 +156,14 @@ int fw_iso_xmit_start(raw1394handle_t handle, int start_on_cycle,
 	return 0;
 }
 
+static inline int abi_has_iso_rx_timestamps(fw_handle_t handle)
+{
+	return handle->abi_version >= 2;
+}
+
 static inline int recv_header_length(fw_handle_t handle)
 {
-	return handle->abi_version >= 2 ? 8 : 4;
+	return abi_has_iso_rx_timestamps(handle) ? 8 : 4;
 }
 
 static int
@@ -179,11 +184,9 @@ flush_recv_packets(raw1394handle_t handle,
 	quadlet_t header, *p, *end;
 	unsigned int len, cycle, dropped;
 	unsigned char channel, tag, sy;
-	int header_has_timestamp;
 
 	p = interrupt->header;
 	end = (void *) interrupt->header + interrupt->header_length;
-	header_has_timestamp = fwhandle->abi_version >= 2;
 	/*
 	 * This is bogus, but it's the best we can do without accurate
 	 * timestamps.  Assume that the first packet was received
@@ -192,7 +195,7 @@ flush_recv_packets(raw1394handle_t handle,
 	 * later.  This also assumes that the interrupt event happened
 	 * immediately after the last packet was received.
 	 */
-	if (!header_has_timestamp) {
+	if (!abi_has_iso_rx_timestamps(fwhandle)) {
 		cycle = interrupt->cycle;
 		cycle &= 0x1fff;
 		cycle += 8000;
@@ -209,7 +212,7 @@ flush_recv_packets(raw1394handle_t handle,
 		channel = (header >> 8) & 0x3f;
 		sy = header & 0x0f;
 
-		if (header_has_timestamp)
+		if (abi_has_iso_rx_timestamps(fwhandle))
 			cycle = be32_to_cpu(*p++) & 0x1fff;
 		else {
 			cycle++;
@@ -293,6 +296,8 @@ static int handle_iso_event(raw1394handle_t handle,
 		int cycle;
 
 		fwhandle->iso.packet_count -= fwhandle->iso.irq_interval;
+
+		/* Check whether the ABI version provides iso tx timestamps. */
 		if (interrupt->header_length) {
 			/*
 			 * Take the cycle of the last packet transmitted, add
diff --git a/src/fw.c b/src/fw.c
index df825c9..5f5bc69 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1445,7 +1445,7 @@ iso_resource_modify(raw1394handle_t handle, unsigned int bandwidth,
 	return 0;
 }
 
-static inline int abi_v2_available(raw1394handle_t handle)
+static inline int abi_has_iso_resource_management(raw1394handle_t handle)
 {
 	return handle->mode.fw->abi_version >= 2;
 }
@@ -1459,7 +1459,7 @@ iso_resource_modify(raw1394handle_t handle, unsigned int bandwidth,
 	return -1;
 }
 
-static inline int abi_v2_available(raw1394handle_t handle)
+static inline int abi_has_iso_resource_management(raw1394handle_t handle)
 {
 	return 0;
 }
@@ -1470,7 +1470,7 @@ int
 fw_bandwidth_modify(raw1394handle_t handle, unsigned int bandwidth,
 		    enum raw1394_modify_mode mode)
 {
-	if (abi_v2_available(handle))
+	if (abi_has_iso_resource_management(handle))
 		return iso_resource_modify(handle, bandwidth, -1, mode);
 	else
 		return ieee1394_bandwidth_modify(handle, bandwidth, mode);
@@ -1480,7 +1480,7 @@ int
 fw_channel_modify(raw1394handle_t handle, unsigned int channel,
 		  enum raw1394_modify_mode mode)
 {
-	if (abi_v2_available(handle))
+	if (abi_has_iso_resource_management(handle))
 		return iso_resource_modify(handle, 0, channel, mode);
 	else
 		return ieee1394_channel_modify(handle, channel, mode);
-- 
1.7.1


-- 
Stefan Richter
-=====-==-=- -==- =-=--
http://arcgraph.de/sr/




