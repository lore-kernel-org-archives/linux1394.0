Date: Sat, 5 Jun 2010 17:13:43 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 7/7] tools/dumpiso: Add write() return code checks, 
	fix harmless format string bug.
In-Reply-To: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
Message-ID: <tkrat.00d92234a18aaebc@s5r6.in-berlin.de>
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

Addresses a few compiler warnings about unused results and format string mismatch.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 tools/dumpiso.c |   22 ++++++++++++----------
 1 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/tools/dumpiso.c b/tools/dumpiso.c
index 02d84c0..d4b2c1b 100644
--- a/tools/dumpiso.c
+++ b/tools/dumpiso.c
@@ -163,13 +163,12 @@ void open_dumpfile()
                 return;
         }
 
-        file = open(filename, O_CREAT | O_WRONLY, 0666);
+        file = creat(filename, 0666);
         if (file < 0) {
                 perror("dumpfile open");
                 exit(1);
         }
-        
-        ftruncate(file, 0);
+
         write_header();
 }
 
@@ -180,18 +179,21 @@ iso_handler(raw1394handle_t handle, unsigned char *data,
         unsigned int dropped)
 {
         int ret;
+        unsigned char pad = 0;
         static unsigned int counter = 0;
 
         if (++counter % 1000 == 0)
                 fprintf(stderr, "\r%uK packets", counter/1000);
 
         /* write header */
-        write(file, &length, sizeof(length));
-        write(file, &channel, sizeof(channel));
-        write(file, &tag, sizeof(tag));
-        write(file, &sy, sizeof(sy));
-        sy = 0;
-        write(file, &sy, sizeof(sy));
+        if (write(file, &length,  sizeof(length))  != sizeof(length)  ||
+            write(file, &channel, sizeof(channel)) != sizeof(channel) ||
+            write(file, &tag,     sizeof(tag))     != sizeof(tag)     ||
+            write(file, &sy,      sizeof(sy))      != sizeof(sy)      ||
+            write(file, &pad,     sizeof(pad))     != sizeof(pad)) {
+                perror("data write");
+                return RAW1394_ISO_ERROR;
+        }
 
         while (length) {
                 ret = write(file, data, length);
@@ -215,7 +217,7 @@ int main(int argc, char **argv)
         parse_args(argc, argv);
 
         fprintf(stderr, "port: %ld\nchannels: %#016llx\nfile: %s\n", which_port,
-                listen_channels, filename);
+                (long long unsigned)listen_channels, filename);
 
         handle = raw1394_new_handle();
         if (!handle) {
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




