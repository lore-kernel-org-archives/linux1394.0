From: Jim Radford <radford@blackbean.org>
Subject: Re: [PATCH] 1/2 request_module support
Message-ID: <20040110192030.GB364@blackbean.org>
References: <20040110191503.GA32337@blackbean.org>
Mime-Version: 1.0
In-Reply-To: <20040110191503.GA32337@blackbean.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 11:21:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Jan 10, 2004 at 11:15:03AM -0800, Jim Radford wrote:
> The linux1394 core subverts normal module loading semantics for
> raw1394, video1394, etc. by registering chardev for all of these
> potential sub devices without re-providing the standard module loading
> semantics.  This patch attempts to fix this.  It was tested and
> written for 2.4, but this patch is with respect to the trunk (2.6).

Actually including the patch this time.

-Jim

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1092)
+++ ieee1394_core.c	(working copy)
@@ -1081,9 +1081,24 @@
 	*module = ieee1394_chardevs[blocknum].module;
 	*file_ops = ieee1394_chardevs[blocknum].file_ops;
 
-	if (*file_ops == NULL)
-		goto out;
+	if (*file_ops == NULL) {
+		char name[20];
 
+		read_unlock(&ieee1394_chardevs_lock);
+
+		sprintf(name, "char-major-%d-%d", IEEE1394_MAJOR, blocknum << 4);
+		printk(KERN_ERR "requesting %s\n",name);
+		request_module(name);
+
+		read_lock(&ieee1394_chardevs_lock);
+
+		*module = ieee1394_chardevs[blocknum].module;
+		*file_ops = ieee1394_chardevs[blocknum].file_ops;
+
+		if (*file_ops == NULL)
+			goto out;
+	}
+
 	if (!try_module_get(*module))
 		goto out;
 



