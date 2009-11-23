Date: Mon, 23 Nov 2009 21:49:31 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] Addendum to 'Calculate iso receive cycles on
	firewire-core'
In-Reply-To: <4B0A5654.2030706@s5r6.in-berlin.de>
Message-ID: <tkrat.072a61ed953ed365@s5r6.in-berlin.de>
References: <20091119200002.GA15244@redhat.com>
	<4B0A5484.5010809@s5r6.in-berlin.de>
	<4B0A5654.2030706@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

The number of packets is a 4th of the number of header bytes (in case of
ABI version 1).  Also, wrap after an increment over 8000.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw-iso.c |    7 +++++--
 1 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 677b98d..88909dc 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -196,7 +196,7 @@ flush_recv_packets(raw1394handle_t handle,
 		cycle = interrupt->cycle;
 		cycle &= 0x1fff;
 		cycle += 8000;
-		cycle -= end - p;
+		cycle -= interrupt->header_length / 4;
 	}
 
 	dropped = 0;
@@ -211,8 +211,11 @@ flush_recv_packets(raw1394handle_t handle,
 
 		if (header_has_timestamp)
 			cycle = be32_to_cpu(*p++) & 0x1fff;
-		else
+		else {
 			cycle++;
+			if (cycle >= 8000)
+				cycle -= 8000;
+		}
 
 		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
 					     channel, tag, sy, cycle, dropped);
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==--= =-== =-===
http://arcgraph.de/sr/




