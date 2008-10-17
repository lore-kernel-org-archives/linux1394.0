Date: Sat, 18 Oct 2008 01:21:46 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [libraw1394 PATCH 03/10] Makes sure a value is returned by the
	function.
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
Message-ID: <tkrat.365a15e8066cc722@s5r6.in-berlin.de>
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

A function can compile without returning something always.

Signed-off-by: Erik Hovland <erik@hovland.org>
---
 src/fw-iso.c |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index f493444..7fb0858 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -76,6 +76,7 @@ queue_packet(fw_handle_t handle,
 		if (err < 0)
 			return -1;
 	}
+	return 0;
 }
 
 static int
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




