From: Jim Radford <radford@indigita.com>
Subject: [PATCH] error path in raw1394_new_handle_on_port
Message-ID: <20030407215547.GA30563@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  7 14:57:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,

Your recently added raw1394_new_handle_on_port forgot to cleanup up in
one error path.

Thanks,
-Jim

Index: src/main.c
===================================================================
--- src/main.c	(revision 104)
+++ src/main.c	(working copy)
@@ -411,8 +411,10 @@
 		return NULL;
 
 tryagain:
-	if (raw1394_get_port_info(handle, NULL, 0) < 0)
+	if (raw1394_get_port_info(handle, NULL, 0) < 0) {
+		raw1394_destroy_handle(handle);
 		return NULL;
+	}
 
 	if (raw1394_set_port(handle, port)) {
 		if (errno == ESTALE || errno == EINTR) {



