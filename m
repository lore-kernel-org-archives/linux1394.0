Date: Sun, 12 Aug 2007 23:27:57 -0700
From: joe@perches.com
Subject: [PATCH] [198/2many] MAINTAINERS - FIREWIRE SUBSYSTEM
Message-ID: <46bff9ed.Ya9JdXR0dvc3Ionf%joe@perches.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: torvalds@linux-foundation.org, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, krh@redhat.com, akpm@linux-foundation.org

Add file pattern to MAINTAINER entry

Signed-off-by: Joe Perches <joe@perches.com>

diff --git a/MAINTAINERS b/MAINTAINERS
index 9aa822a..18dfe29 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1895,12 +1895,15 @@ S:	Maintained
 F:	fs/*
 
 FIREWIRE SUBSYSTEM
-P:	Kristian Hoegsberg, Stefan Richter
-M:	krh@redhat.com, stefanr@s5r6.in-berlin.de
+P:	Kristian Hoegsberg
+M:	krh@redhat.com
+P:	Stefan Richter
+M:	stefanr@s5r6.in-berlin.de
 L:	linux1394-devel@lists.sourceforge.net
 W:	http://www.linux1394.org/
 T:	git kernel.org:/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
 S:	Maintained
+F:	drivers/ieee/1394/
 
 FIRMWARE LOADER (request_firmware)
 L:	linux-kernel@vger.kernel.org



