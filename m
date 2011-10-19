Date: Wed, 19 Oct 2011 13:31:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libavc1394] Increase 1394 transaction retry delay for old
	camcorders
Message-ID: <20111019133145.0c7243dd@stein>
In-Reply-To: <20111019132536.4aa84f05@stein>
References: <20111019132536.4aa84f05@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

Some older Panasonic made camcorders (Panasonic AG-EZ30 and NV-DX110,
Grundig Scenos DLC 2000) reject requests with ack_busy_X if a request is
sent immediately after they sent a response to a prior transaction.

One or two retries after about 10 millisecods works reliably with these
camcorders, whereas the former 20 microseconds delay was too low,
especially with current kernels with possibly lower 1394 transaction
handling latency than with older kernels.
---
 common/raw1394util.h |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Index: b/common/raw1394util.h
===================================================================
--- a/common/raw1394util.h
+++ b/common/raw1394util.h
@@ -12,9 +12,9 @@ extern "C"
 #endif
 
 /* maximum number of retry attempts on raw1394 async transactions */
-#define MAXTRIES 20
+#define MAXTRIES 10
 /* amount of delay in nanoseconds to wait before retrying raw1394 async transaction */
-#define RETRY_DELAY 20000
+#define RETRY_DELAY (10 * 1000 * 1000)
 
 /* Mask and shift macros */
 #define RAW1394_MASK_ACK(x) ((x) >> 16)

-- 
Stefan Richter
-=====-==-== =-=- =--==
http://arcgraph.de/sr/



