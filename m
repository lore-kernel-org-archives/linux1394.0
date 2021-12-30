From: ycaibb <ycaibb@gmail.com>
Subject: [PATCH] treewide: fix resource leaks
Date: Thu, 30 Dec 2021 14:57:05 +0800
Message-Id: <20211230065705.94753-1-ycaibb@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, ycaibb <ycaibb@gmail.com>

In the method main() of nosy-dump.c, the files opened may not explicitly closed.

Signed-off-by: ycaibb <ycaibb@gmail.com>
---
 tools/firewire/nosy-dump.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/firewire/nosy-dump.c b/tools/firewire/nosy-dump.c
index 156e0356e814..d5431bb6ca99 100644
--- a/tools/firewire/nosy-dump.c
+++ b/tools/firewire/nosy-dump.c
@@ -972,8 +972,12 @@ int main(int argc, const char *argv[])
 
 	while (run) {
 		if (input != NULL) {
-			if (fread(&length, sizeof length, 1, input) != 1)
+			if (fread(&length, sizeof length, 1, input) != 1){
+				if (output != NULL)
+					fclose(output);
+				close(fd);
 				return 0;
+			}
 			fread(buf, 1, length, input);
 		} else {
 			poll(pollfds, 2, -1);
@@ -983,6 +987,7 @@ int main(int argc, const char *argv[])
 				case 'q':
 					if (output != NULL)
 						fclose(output);
+					close(fd);
 					return 0;
 				}
 			}
-- 
2.33.0




