Date: Sun, 5 Sep 2010 02:00:59 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] Be more careful when copying response payloads on
	firewire-core
Message-ID: <tkrat.6fdbe4a72b73916a@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When faced with bogus config ROM read responses from an audio device
that did not support block requests as advertized, libffado's csr1212
code was able to recover when running on top of raw1394 but corrupted
its config ROM cache when running on top of firewire-core.
http://subversion.ffado.org/ticket/299

While the actual cause was a combination of firmware bug of the device
and bug in csr1212.c of libbfado, the much less graceful behavior when
running of firewire-core was obviously a flaw in libraw1394's
firewire-core backend.  Hence,
  - better not copy response data if rcode != RCODE_COMPLETE.
  - Do not copy more data than the actual response contained.

The latter safeguard is not overly effective though.  The libraw1394 API
has no means to inform a client about the error case that a responder
node sent less bytes than were requested.  (The case that the responder
sent more bytes than requested is covered up by the kernel already.)
Should we synthesize an I/O failure?  Does not sound ideal either.
However, such a size mismatch should never happen; the important part of
this change is the RCODE_COMPLETE check.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |    6 ++++--
 1 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 54f0a2b..b0dd59a 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -304,8 +304,10 @@ handle_device_event(raw1394handle_t handle,
 	case FW_CDEV_EVENT_RESPONSE:
 		rc = u64_to_ptr(u->response.closure);
 
-		if (rc->data != NULL)
-			memcpy(rc->data, u->response.data, rc->length);
+		if (rc->data != NULL && u->response.rcode == RCODE_COMPLETE) {
+			/* Kernel ensures u->response.length <= rc->length. */
+			memcpy(rc->data, u->response.data, u->response.length);
+		}
 
 		errcode = fw_to_raw1394_errcode(u->response.rcode);
 		tag = rc->tag;
-- 
Stefan Richter
-=====-==-=- =--= --=-=
http://arcgraph.de/sr/




