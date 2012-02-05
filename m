Date: Sun, 5 Feb 2012 14:12:39 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 inotify handling fixes
Message-ID: <20120205141239.6b69f602@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Peter Hurley <phurley@charter.net>

I just pushed the following out to libraw1394.git, "master" branch:

Peter Hurley (2):
      Reset device fd upon error condition in handle_inotify()
      Process multiple inotify events

 src/fw.c |   36 ++++++++++++++++++++++++++++--------
 1 files changed, 28 insertions(+), 8 deletions(-)

Peter had submitted those two patches together with two other ones related
to how bus resets and topology changes are handled but these issues need
more work (https://redmine.user.in-berlin.de/issues/141 and
https://redmine.user.in-berlin.de/issues/142).

And I furthermore committed to libraw1394.git, "testing" branch:

Stefan Richter (1):
      Continue inotify event handling even after failure in one event

 src/fw.c |    6 ++----
 1 files changed, 2 insertions(+), 4 deletions(-)

I am quoting all three patches below for review.

The last patch highlights an issue with how the juju backend passes errors
from its internal event handlers or from the application's callbacks up to
the raw1394_loop_iterate() call site:  It handles all the pending epoll
events, then returns the return code of the handler that happened to be
executed as the last one.  That's rather arbitrary and not quite how
applications might expect it from how it the raw1394_loop_iterate() API is
documented and implemented in the linux1394 backend.  This is not easily
fixed, it seems.

If there are no complaints about the three commits, I am going to release
libraw1394 v2.0.8 with them in a few days.

---------------------------------- 8< ----------------------------------

>From ea4acf08bc71872215be84deabfb42b9133660ab Mon Sep 17 00:00:00 2001
From: Peter Hurley <phurley@charter.net>
Date: Wed, 27 Oct 2010 09:28:24 -0400
Subject: [PATCH 1/3] Reset device fd upon error condition in handle_inotify=
()

If an error is encountered while adding a new device in inotify
handling, make sure the fd is marked invalid (-1).

Signed-off-by: Peter Hurley <phurley@charter.net>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index cfaab13..2d8a292 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -426,6 +426,7 @@ handle_inotify(raw1394handle_t handle, struct epoll_clo=
sure *ec,
 	ep.data.ptr =3D &fwhandle->devices[i].closure;
 	if (epoll_ctl(fwhandle->epoll_fd, EPOLL_CTL_ADD, fd, &ep) < 0) {
 		close(fd);
+		fwhandle->devices[i].fd =3D -1;
 		return -1;
 	}
=20

>From c6569f39f17af1b05a8a9806d794343a65a0f267 Mon Sep 17 00:00:00 2001
From: Peter Hurley <phurley@charter.net>
Date: Wed, 27 Oct 2010 09:29:48 -0400
Subject: [PATCH 2/3] Process multiple inotify events

If multiple inotify events are presented, process *all* of them.
This can happen when several device adds are pushed simultaneously.
handle_inotify() was refactored.

Signed-off-by: Peter Hurley <phurley@charter.net>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |   35 +++++++++++++++++++++++++++--------
 1 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 2d8a292..558767c 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -360,21 +360,16 @@ handle_device_event(raw1394handle_t handle,
 }
=20
 static int
-handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
-	       __uint32_t events)
+process_inotify_event(fw_handle_t fwhandle, struct inotify_event *event)
 {
-	fw_handle_t fwhandle =3D handle->mode.fw;
-	struct inotify_event *event;
 	char filename[32];
 	struct fw_cdev_get_info info;
 	struct fw_cdev_event_bus_reset reset;
 	struct epoll_event ep;
-	int i, len, fd, phy_id, fname_str_sz;
+	int i, fd, phy_id, fname_str_sz;
=20
-	event =3D (struct inotify_event *) fwhandle->buffer;
-	len =3D read(fwhandle->inotify_fd, event, BUFFER_SIZE);
 	if (!(event->mask & IN_CREATE))
-		return -1;
+		return 0;
 	if (!is_fw_device_name(event->name))
 		return 0;
 	snprintf(filename, sizeof filename, FW_DEVICE_DIR "/%s", event->name);
@@ -433,6 +428,30 @@ handle_inotify(raw1394handle_t handle, struct epoll_cl=
osure *ec,
 	return 0;
 }
=20
+static int
+handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
+	       __uint32_t events)
+{
+	fw_handle_t fwhandle =3D handle->mode.fw;
+	struct inotify_event *event;
+	int len;
+	int retval =3D 0;
+
+	event =3D (struct inotify_event *) fwhandle->buffer;
+	len =3D read(fwhandle->inotify_fd, event, BUFFER_SIZE);
+
+	while (len >=3D sizeof(struct inotify_event)) {
+		retval =3D process_inotify_event(fwhandle, event);
+		if (retval =3D=3D -1)
+			break;
+		len -=3D sizeof(struct inotify_event) + event->len;
+		event =3D (struct inotify_event *) ((char *)event +
+				(sizeof(struct inotify_event) + event->len));
+	}
+
+	return retval;
+}
+
 int fw_loop_iterate(raw1394handle_t handle)
 {
 	int i, count, retval =3D 0;

>From 2094c86d5c6f0dfddce8ce05b11b6a14f52cbac3 Mon Sep 17 00:00:00 2001
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date: Sun, 5 Feb 2012 12:02:37 +0100
Subject: [PATCH 3/3] Continue inotify event handling even after failure in =
one event

If read() on the inotify handle gave us several events at once, and handling
one of them resulted in whatever error, there is little reason not to try
handling the rest of the events.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |    6 ++----
 1 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 558767c..cccfb7d 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -434,16 +434,14 @@ handle_inotify(raw1394handle_t handle, struct epoll_c=
losure *ec,
 {
 	fw_handle_t fwhandle =3D handle->mode.fw;
 	struct inotify_event *event;
-	int len;
+	ssize_t len;
 	int retval =3D 0;
=20
 	event =3D (struct inotify_event *) fwhandle->buffer;
 	len =3D read(fwhandle->inotify_fd, event, BUFFER_SIZE);
=20
 	while (len >=3D sizeof(struct inotify_event)) {
-		retval =3D process_inotify_event(fwhandle, event);
-		if (retval =3D=3D -1)
-			break;
+		retval |=3D process_inotify_event(fwhandle, event);
 		len -=3D sizeof(struct inotify_event) + event->len;
 		event =3D (struct inotify_event *) ((char *)event +
 				(sizeof(struct inotify_event) + event->len));

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- --=3D- --=3D-=3D
http://arcgraph.de/sr/



