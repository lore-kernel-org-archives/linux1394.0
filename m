Message-ID: <4196D2F8.3020203@gentoo.org>
From: Daniel Drake <dsd@gentoo.org>
MIME-Version: 1.0
Subject: [PATCH 2/3] raw1394: __copy_from_user check
Content-Type: multipart/mixed;
 boundary="------------050005010105030202050603"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 14 13:15:12 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

This is a multi-part message in MIME format.
--------------050005010105030202050603
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Add a check for the return value of __copy_to_user
Depends on the previous whitespace fix patch.

Signed-off-by: Daniel Drake <dsd@gentoo.org>

--------------050005010105030202050603
Content-Type: text/plain;
 name="raw1394-02-check-copy-from-user.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="raw1394-02-check-copy-from-user.patch"

--- linux/drivers/ieee1394/raw1394.c.orig	2004-11-14 03:02:30.000000000 +0000
+++ linux/drivers/ieee1394/raw1394.c	2004-11-14 03:12:12.928827600 +0000
@@ -447,9 +447,12 @@ static ssize_t raw1394_read(struct file 
 			req->req.error = RAW1394_ERROR_MEMFAULT;
 		}
 	}
-	__copy_to_user(buffer, &req->req, sizeof(req->req));
 
 	free_pending_request(req);
+
+	if (__copy_to_user(buffer, &req->req, sizeof(req->req)))
+		return -EFAULT;
+
 	return sizeof(struct raw1394_request);
 }
 

--------------050005010105030202050603--



