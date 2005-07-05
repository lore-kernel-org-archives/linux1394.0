From: Olaf Hering <olh@suse.de>
Subject: [PATCH] missing malloc result check in libavc1394
Message-ID: <20050705083647.GA20217@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  5 01:37:15 2005
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The comment is misleading, the caller has to free the pointer, just like
for strdup.
malloc can return NULL, caller has to check result as well.


 libavc1394/avc1394_vcr.c |    3 ++-
 1 files changed, 2 insertions(+), 1 deletion(-)

Index: libavc1394/libavc1394/avc1394_vcr.c
===================================================================
--- libavc1394.orig/libavc1394/avc1394_vcr.c
+++ libavc1394/libavc1394/avc1394_vcr.c
@@ -283,8 +283,9 @@ avc1394_vcr_get_timecode(raw1394handle_t
 		return NULL;
 	}
 	
-	output = malloc(12); // XXX: memory leak!
+	output = malloc(12);
 	// consumer timecode format
+	if (output)
 	sprintf(output, "%2.2x:%2.2x:%2.2x:%2.2x",
 		response[1] & 0x000000ff,
 		(response[1] >> 8) & 0x000000ff,



