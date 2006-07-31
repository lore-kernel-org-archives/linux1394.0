Subject: polling file operation in video1394
From: David Moore <dcm@MIT.EDU>
Date: Mon, 31 Jul 2006 01:50:14 -0400
Message-Id: <1154325014.3914.36.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dear linux1394 developers,

The video1394 module has a conspicuous omission:  It does not support
the poll file operation to tell you when a new buffer is available for
reading.  I would very much like to be able to do that so I can
integrate frame grabbing into a single-threaded event loop (such as gtk)
without a lot of hassle.  Attached is a short patch that adds the
support.  It applies against 2.6.17.  Is this the correct place to send
such a patch?

Let me know if there are any questions or concerns.

Regards,

David

--- video1394.c.orig	2006-07-31 00:28:25.000000000 -0400
+++ video1394.c	2006-07-31 00:56:54.000000000 -0400
@@ -1190,6 +1190,34 @@
 	return res;
 }
 
+static unsigned int video1394_poll(struct file *file, poll_table *pt)
+{
+	struct file_ctx *ctx = file->private_data;
+	unsigned int mask = 0;
+	unsigned long flags;
+	struct dma_iso_ctx *d;
+	int i;
+
+	if (ctx->current_ctx == NULL) {
+		PRINT(KERN_ERR, ctx->ohci->host->id, "Current iso context not set");
+		return POLLERR;
+	}
+	d = ctx->current_ctx;
+
+	poll_wait(file, &d->waitq, pt);
+
+	spin_lock_irqsave(&d->lock, flags);
+	for (i = 0; i < d->num_desc; i++) {
+		if (d->buffer_status[i] == VIDEO1394_BUFFER_READY) {
+			mask |= POLLIN | POLLRDNORM;
+			break;
+		}
+	}
+	spin_unlock_irqrestore(&d->lock, flags);
+
+	return mask;
+}
+
 static int video1394_open(struct inode *inode, struct file *file)
 {
 	int i = ieee1394_file_to_instance(file);
@@ -1258,6 +1286,7 @@
 #ifdef CONFIG_COMPAT
 	.compat_ioctl = video1394_compat_ioctl,
 #endif
+	.poll =		video1394_poll,
 	.mmap =		video1394_mmap,
 	.open =		video1394_open,
 	.release =	video1394_release





