Date: Sat, 18 Oct 2008 01:22:43 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [libraw1394 PATCH 05/10] Compare unsigned values instead of
	subtracting them.
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
Message-ID: <tkrat.03b9ce4bcc82af8c@s5r6.in-berlin.de>
References: <20080930210532.GA13543@hovland.org>
	<tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Erik Hovland <erik@hovland.org>

From: Erik Hovland <erik@hovland.org>
Date: Tue, 30 Sep 2008 14:05:32 -0700

Unsigned values do not return signed values when subtracted
and the right operand is larger then the left operand.
---
 src/fw.c |    5 +++--
 1 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 37e8ea3..2faa23c 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1314,9 +1314,10 @@ fw_bandwidth_modify (raw1394handle_t handle,
         compare = ntohl (buffer);
 	switch (mode) {
 	case RAW1394_MODIFY_ALLOC:
-		swap = compare - bandwidth;
-		if (swap < 0)
+		if (compare < bandwidth)
 			return -1;
+
+		swap = compare - bandwidth;
 		break;
 
 	case RAW1394_MODIFY_FREE:
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




