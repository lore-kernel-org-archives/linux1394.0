From: Ben Collins <bcollins@debian.org>
Subject: Re: cat /proc/bus/ieee1394/devices crashes the kernel
Message-ID: <20030501181316.GP354@phunnypharm.org>
References: <XFMail.20030501170456.balazs.konya@quark.lu.se>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="GLp9dJVi+aaipsRk"
Content-Disposition: inline
In-Reply-To: <XFMail.20030501170456.balazs.konya@quark.lu.se>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 11:39:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Balazs Konya <balazs.konya@quark.lu.se>
Cc: linux1394-devel@lists.sourceforge.net

--GLp9dJVi+aaipsRk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, May 01, 2003 at 05:04:56PM +0200, Balazs Konya wrote:
> Hello,
> 
> I have accidentally bumped into this serious system crash with ieee1394:
> 
> Having the firewire modules loaded (ohci1394,ieee1394,sbp2)
> and running a raid on a couple of external disks via fireware the simple user
> command 
> 
> cat /proc/bus/ieee1394/devices

Please give the attached patch a try. I haven't tested it, but I am
pretty sure it will work (don't leave anything important open when you
run it though :).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--GLp9dJVi+aaipsRk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="nodemgr-procfs.diff"

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 913)
+++ nodemgr.c	(working copy)
@@ -92,15 +92,26 @@
 
 #ifdef CONFIG_PROC_FS
 
-#define PUTF(fmt, args...) out += sprintf(out, fmt, ## args)
+#define PUTF(fmt, args...)				\
+do {							\
+	len += sprintf(page + len, fmt, ## args);	\
+	pos = begin + len;				\
+	if (pos < off) {				\
+		len = 0;				\
+		begin = pos;				\
+	}						\
+	if (pos > off + count)				\
+		goto done_proc;				\
+} while (0)
 
+
 static int raw1394_read_proc(char *page, char **start, off_t off,
 			     int count, int *eof, void *data)
 {
 	struct list_head *lh;
 	struct node_entry *ne;
-	int len;
-	char *out = page;
+	off_t begin = 0, pos = 0;
+	int len = 0;
 
 	if (down_interruptible(&nodemgr_serialize))
 		return -EINTR;
@@ -180,19 +191,19 @@
 
 	}
 
+done_proc:
 	up(&nodemgr_serialize);
 
-	len = out - page;
-	len -= off;
-	if (len < count) {
+	*start = page + (off - begin);
+	len -= (off - begin);
+	if (len > count)
+		len = count;
+	else {
 		*eof = 1;
 		if (len <= 0)
 			return 0;
-	} else
-		len = count;
+	}
 
-        *start = page + off;
-
 	return len;
 }
 

--GLp9dJVi+aaipsRk--



