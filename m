Date: Sat, 13 Aug 2011 18:54:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] retry raw1394_read/write/lock/lock64 with delays
	after ack-busy
Message-ID: <20110813185405.5e627915@stein>
In-Reply-To: <20110813174420.34d342d8@stein>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
	<20110812214346.1d768c57@stein> <20110813152102.704c524d@stein>
	<20110813174420.34d342d8@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tps <tps@netmaster.dk>, Dan Dennedy <dan@dennedy.org>, =?UTF-8?B?UmVu?= =?UTF-8?B?w6k=?= Fritz <rene@colorcube.de>
Cc: linux1394-devel@lists.sourceforge.net

Applications or higher-level libraries have retry strategies of their own
in place, but they don't work too well sometimes.  For example, old
Panasonic camcorders require pauses in the order of several milliseconds
between response of a former transaction and request of the next one,
but libavc1394 and libiec61883 retry already after 20 microseconds.

This change cures all FCP transaction failures ("send oops") in kino and
dvgrab that I was getting with Panasonic NV-DX110.

The additional latency in raw1394_read/write/lock/lock64 appears to be
the better alternative compared to terminal I/O failures.  Besides, a
caller of this blocking request API should at least in theory be
prepared to cope with transaction durations in the order of a few seconds.
IEEE 1394 specifies split transaction timeouts of up to 8 seconds.  An
application which needs more control should use the non-blocking request
API, i.e. raw1394_start_read/write/lock/lock64.

We specifically only retry after ack-busy, not after any of the other
types of transaction failures that may or may not succeed if retried.

This change is only done in the firewire-core backend (a.k.a. juju).
The same could be added to the raw1394 backend (a.k.a. linux1394) but is
not as important there, perhaps because transaction completion latency
in the ieee1394 core very much increases the success rate of existing
retry code in libavc1394 and friends.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
With this and the kernel patch, dvgrab, kdenlive, and kino work fine for me.

 src/fw.c |   25 ++++++++++++++++++++++++-
 1 files changed, 24 insertions(+), 1 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index fc51e2f..aeb1f37 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1281,7 +1281,7 @@ sync_callback(raw1394handle_t handle, void *data, raw1394_errcode_t err)
 }
 
 static int
-send_request_sync(raw1394handle_t handle, int tcode,
+_send_request_sync(raw1394handle_t handle, int tcode,
 		  nodeid_t node, nodeaddr_t addr,
 		  size_t in_length, void *in, size_t out_length, void *out)
 {
@@ -1309,6 +1309,29 @@ send_request_sync(raw1394handle_t handle, int tcode,
 	return (errno ? -1 : 0);
 }
 
+static int
+send_request_sync(raw1394handle_t handle, int tcode,
+		  nodeid_t node, nodeaddr_t addr,
+		  size_t in_length, void *in, size_t out_length, void *out)
+{
+	fw_handle_t fwhandle = handle->mode.fw;
+	int i, ret;
+
+	/*
+	 * Retry after ack-busy, but give the responder some breathing room.
+	 * 10 ms delay between retries is proper for ancient camcorders.
+	 */
+	for (i = 1; ; i++) {
+		ret = _send_request_sync(handle, tcode, node, addr,
+					 in_length, in, out_length, out);
+		if (ret == 0 || i == 10 || fwhandle->err != -RCODE_BUSY)
+			break;
+		usleep(i * 10000);
+	}
+
+	return ret;
+}
+
 int
 read_config_rom(fw_handle_t handle, nodeid_t node, nodeaddr_t addr,
 	     size_t length, quadlet_t *buffer)
-- 
1.7.3.4



-- 
Stefan Richter
-=====-==-== =--- -==-=
http://arcgraph.de/sr/



