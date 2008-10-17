Date: Sat, 18 Oct 2008 01:21:14 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [libraw1394 PATCH 02/10] Makes sure to check any return values
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
Message-ID: <tkrat.c5b39fc8008bb7a4@s5r6.in-berlin.de>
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

The return value of any function should be checked if that function
uses the return value to provide some sort of status information.

Signed-off-by: Erik Hovland <erik@hovland.org>
---
 tools/testlibraw.c |    3 ++-
 1 files changed, 2 insertions(+), 1 deletions(-)

diff --git a/tools/testlibraw.c b/tools/testlibraw.c
index efd87ad..1064a38 100644
--- a/tools/testlibraw.c
+++ b/tools/testlibraw.c
@@ -180,7 +180,8 @@ int main(int argc, char **argv)
                         perror("failed");
                         continue;
                 }
-                raw1394_loop_iterate(handle);
+                if (raw1394_loop_iterate(handle))
+			perror("failed");
         }
 
         printf("\nusing standard tag handler and synchronous calls\n");
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




