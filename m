Date: Fri, 15 Oct 2010 07:33:43 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] arm on firewire-core: Remove leftover debug printfs
Message-ID: <tkrat.e8f8f8fed04b23ab@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |    6 ------
 1 files changed, 0 insertions(+), 6 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 9e942da..baa3e93 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -763,9 +763,6 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 	switch (tcode) {
 	case TCODE_WRITE_QUADLET_REQUEST:
 	case TCODE_WRITE_BLOCK_REQUEST:
-		printf("got write request, offset=0x%012llx, length=%d\n",
-		       offset, (int)length);
-
 		type = RAW1394_ARM_WRITE;
 		in_length = length;
 		response.rcode  = RCODE_COMPLETE;
@@ -775,9 +772,6 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 
 	case TCODE_READ_QUADLET_REQUEST:
 	case TCODE_READ_BLOCK_REQUEST:
-		printf("got read request, offset=0x%012llx, length=%d\n",
-		       offset, (int)length);
-
 		type = RAW1394_ARM_READ;
 		in_length = 0;
 		response.rcode = RCODE_COMPLETE;
-- 
Stefan Richter
-=====-==-=- =-=- -====
http://arcgraph.de/sr/




