Date: Sat, 30 Jun 2012 19:30:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 1/5] Fix documentation of
	raw1394_iso_multichannel_recv_init()
Message-ID: <20120630193044.4b1052f4@stein>
In-Reply-To: <20120630192925.2cb40fb3@stein>
References: <20120630192925.2cb40fb3@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There is no speed argument.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/raw1394.h |    1 -
 1 file changed, 1 deletion(-)

diff --git a/src/raw1394.h b/src/raw1394.h
index a7a0df4..788d682 100644
--- a/src/raw1394.h
+++ b/src/raw1394.h
@@ -200,7 +200,6 @@ int raw1394_iso_recv_init(raw1394handle_t handle,
  * @buf_packets: number of isochronous packets to buffer
  * @max_packet_size: largest packet you need to handle, in bytes (not including
  * the isochronous header)
- * @speed: speed at which to receive
  * @irq_interval: maximum latency of wake-ups, in packets (-1 if you don't care)
  *
  * Allocates all user and kernel resources necessary for isochronous reception.
-- 
1.7.10.2



-- 
Stefan Richter
-=====-===-- -==- ====-
http://arcgraph.de/sr/



