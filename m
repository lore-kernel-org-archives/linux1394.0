Subject: fw_new_handle never returns NULL neither when the devices couldn't
	be accessed
From: Xavier Queralt Mateu <xqueralt@gmail.com>
Content-Type: multipart/mixed; boundary="=-6h5cfLzGoByPewcPNA5Z"
Date: Fri, 30 Jan 2009 13:46:53 +0100
Message-Id: <1233319613.3676.17.camel@xqueralt>
Mime-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-6h5cfLzGoByPewcPNA5Z
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

while playing with gstreamer I've discovered an strange behavior with
the ieee1394 components. Everything is detailed on the bug I filled:

http://bugzilla.gnome.org/show_bug.cgi?id=566121

Before, when creating a new handle (with raw1394_new_handle) and an
error occurred the method returned NULL and we could be aware of such
error.

Now, since the new stack's support was added, that is not true anymore.
It returns always a handler.

With the attached patch the fw_new_handle will return NULL when no ports
could be opened. This will preserve the old behavior and won't break old
applications.

Thanks,

xqm

--=-6h5cfLzGoByPewcPNA5Z
Content-Disposition: attachment; filename=libraw1394.fw_new_handle.diff
Content-Type: text/x-patch; name=libraw1394.fw_new_handle.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

diff --git a/src/fw.c b/src/fw.c
index 8cca403..ac5bf43 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -464,6 +464,11 @@ fw_handle_t fw_new_handle(void)
 
 	scan_devices(handle);
 
+	if (!handle->port_count) {
+                free(handle);
+                return NULL;
+        }
+
 	return handle;
 
  out_inotify:

--=-6h5cfLzGoByPewcPNA5Z--




