Date: Sat, 18 Oct 2008 01:25:30 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [libraw1394 PATCH 10/10] Fix segfault in juju's handle_arm_request
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
Message-ID: <tkrat.cb3a0b9b7ceeb355@s5r6.in-berlin.de>
References: <20080930210532.GA13543@hovland.org>
	<tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Erik Hovland <erik@hovland.org>

The buffer pointers were uninitialized, leading to segfault in memcpy.
Bug report and initial version of the fix by Adrian Knoth.
---
 src/fw.c |    2 ++
 1 files changed, 2 insertions(+), 0 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 4ef084d..eacbaaa 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -773,10 +773,12 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 	}
 	rrb->request.generation = fwhandle->reset.generation;
 	rrb->request.buffer_length = in_length;
+	rrb->request.buffer = rrb->data;
 	memcpy(rrb->request.buffer, request->data, in_length);
 
 	rrb->response.response_code = response.rcode;
 	rrb->response.buffer_length = response.length;
+	rrb->response.buffer = rrb->data + in_length;
 	memcpy(rrb->response.buffer,
 	       allocation->data + offset, response.length);
 
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




