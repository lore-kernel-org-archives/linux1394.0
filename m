Date: Sat, 16 May 2009 11:00:47 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] testlibraw: fix printing of local config ROM
Message-ID: <tkrat.bfa907356e3ed28c@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Since "testlibraw: test all cards instead of only the first", the
actual ROM content wasn't printed anymore due to a mistake in a
printf format string.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 tools/testlibraw.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/tools/testlibraw.c b/tools/testlibraw.c
index 82b8ee5..ea79bc7 100644
--- a/tools/testlibraw.c
+++ b/tools/testlibraw.c
@@ -132,7 +132,7 @@ test_config_rom(raw1394handle_t handle)
 	       retval, rom_size, rom_version);
 	printf("    here are the first 10 quadlets:\n");
 	for (i = 0; i < 10; i++)
-		printf("    0x%08x\n", i, rom[i]);
+		printf("    0x%08x\n", rom[i]);
 
 	retval = raw1394_update_config_rom(handle, rom, rom_size, rom_version);
 	printf("    update_config_rom returned %d\n", retval);
-- 
1.6.0.6

And now I'm going to hide beneath a brown paperback.

BTW, Dan, one of these days I should also write a patch to use
firewire-cdev's new asynchronous stream ioctl, to go along with the
other three patches which let libraw1394 use new ioctls of kernel
2.6.30...  It's hard to imagine that any userspace application ever
would use asynchronous streams, but since we have support of them now we
should also expose them in libraw1394.
-- 
Stefan Richter
-=====-==--= -=-= =----
http://arcgraph.de/sr/




