Date: Thu, 17 Jan 2008 16:20:25 +0200
From: Mikko Rapeli <mikko.rapeli@teleca.com>
Subject: [PATCH] Use juju/inotify-nosys.h if <sys/inotify.h> is not found.
Message-ID: <20080117142025.GF9371@fitfioullt278>
References: <20080117141850.GE9371@fitfioullt278>
MIME-Version: 1.0
In-Reply-To: <20080117141850.GE9371@fitfioullt278>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Use juju/inotify-nosys.h if <sys/inotify.h> is not found.

---
 configure.ac   |    1 +
 juju/raw1394.c |    7 ++++++-
 2 files changed, 7 insertions(+), 1 deletions(-)

diff --git a/configure.ac b/configure.ac
index 7e5dd66..e5b25cc 100644
--- a/configure.ac
+++ b/configure.ac
@@ -29,6 +29,7 @@ if ! test -z "$with_juju_dir" ; then
    JUJU_DIR="$with_juju_dir"
    LIB_SUBDIR=juju
    AC_SUBST(JUJU_DIR)
+   AC_CHECK_HEADERS([sys/inotify.h])
 else
    LIB_SUBDIR=src
 fi
diff --git a/juju/raw1394.c b/juju/raw1394.c
index 7f73b3b..8e0be65 100644
--- a/juju/raw1394.c
+++ b/juju/raw1394.c
@@ -25,7 +25,6 @@
 #include <dirent.h>
 #include <sys/ioctl.h>
 #include <sys/epoll.h>
-#include <sys/inotify.h>
 #include <unistd.h>
 #include <fcntl.h>
 #include <errno.h>
@@ -33,6 +32,12 @@
 
 #include "juju.h"
 
+#ifdef HAVE_SYS_INOTIFY_H
+#include <sys/inotify.h>
+#else
+#include "inotify-nosys.h"
+#endif
+
 raw1394_errcode_t
 raw1394_get_errcode(raw1394handle_t handle)
 {
-- 
1.4.4.4




