Date: Sat, 5 Jun 2010 17:13:01 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 6/7] tools/testlibraw: Fix a harmless format string
	bug.
In-Reply-To: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
Message-ID: <tkrat.2581f3394dde7887@s5r6.in-berlin.de>
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

The compiler warned that size_t and %d don't go well together.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 tools/testlibraw.c |    4 ++--
 1 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testlibraw.c b/tools/testlibraw.c
index ea79bc7..6547c00 100644
--- a/tools/testlibraw.c
+++ b/tools/testlibraw.c
@@ -55,7 +55,7 @@ int my_fcp_handler(raw1394handle_t handle, nodeid_t nodeid, int response,
                    size_t length, unsigned char *data)
 {
 	printf("    got fcp %s from node %d of %d bytes:",
-	       (response ? "response" : "command"), nodeid & 0x3f, length);
+	       (response ? "response" : "command"), nodeid & 0x3f, (int)length);
 
 	if (memcmp(fcp_data, data, sizeof fcp_data) != 0)
 		printf("ERROR: fcp payload not correct\n");
@@ -129,7 +129,7 @@ test_config_rom(raw1394handle_t handle)
 	retval = raw1394_get_config_rom(handle, rom, 0x100,
 					&rom_size, &rom_version);
 	printf("    get_config_rom returned %d, romsize %d, rom_version %d\n",
-	       retval, rom_size, rom_version);
+	       retval, (int)rom_size, rom_version);
 	printf("    here are the first 10 quadlets:\n");
 	for (i = 0; i < 10; i++)
 		printf("    0x%08x\n", rom[i]);
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




