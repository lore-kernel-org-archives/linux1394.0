Subject: ["Randy.Dunlap" <rddunlap@osdl.org>] [PATCH] unchecked copy_from_user in ieee1394/amdtp
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Message-ID: <m3smp2mtfx.fsf@dhcp-22-11.beolan.bang-olufsen.dk>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 19 08:25:15 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain


Hi Ben,

I got this from the kernel janitors via Randy Dunlap.

best regards,
Kristian



--=-=-=
Content-Type: message/rfc822
Content-Disposition: inline

X-From-Line: rddunlap@osdl.org  Fri Jul 18 22:48:18 2003
Return-Path: <rddunlap@osdl.org>
X-Flags: 0000
Delivered-To: GMX delivery to krh@gmx.co.uk
Date: Fri, 18 Jul 2003 22:48:18 -0700
From: "Randy.Dunlap" <rddunlap@osdl.org>
To: torvalds@osdl.org, akpm@osdl.org
Cc: hogsberg@users.sourceforge.net
Subject: [PATCH] unchecked copy_from_user in ieee1394/amdtp
Message-Id: <20030718224818.270b8a32.rddunlap@osdl.org>
Organization: OSDL
X-Mailer: Sylpheed version 0.8.11 (GTK+ 1.2.10; i686-pc-linux-gnu)
X-GMX-Antivirus: -1 (not scanned, may not use virus scanner)
X-GMX-Antispam: 0 (Mail was not recognized as spam)
X-Content-Length: 1411
Xref: localhost.localdomain mail.misc:1618
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii


Hi-

>From the KJ patchset,
author: Daniele Bellucci <bellucda@tiscali.it>

Fixes an unchecked copy_from_user in ieee1394/amdtp.

Please apply to 2.6.0-test1-current.

Thanks,
--
~Randy


Date: 13 Jul 2003 00:12:58 +0200
From: Daniele Bellucci <bellucda@tiscali.it>
To: kernel janitor ml <kernel-janitor-discuss@lists.sourceforge.net>
Subject: [PATCH] Audit copy_from_user in drivers/ieee1394/amdtp.c [2.5.74]


	
Another patch for the upcoming 2.5.75-kj1.

The day when no more audit on copy_*_user are left, is coming 8)


diff -urN 1.0/drivers/ieee1394/amdtp.c 1.1/drivers/ieee1394/amdtp.c
--- 1.0/drivers/ieee1394/amdtp.c	2003-07-13 00:07:09.000000000 +0200
+++ 1.1/drivers/ieee1394/amdtp.c	2003-07-13 00:09:40.000000000 +0200
@@ -62,6 +62,12 @@
  * - Maybe make an ALSA interface, that is, create a file_ops
  *   implementation that recognizes ALSA ioctls and uses defaults for
  *   things that can't be controlled through ALSA (iso channel).
+ *
+ *   Changes:
+ *
+ * - Audit copy_from_user in amdtp_write.
+ *                           Daniele Bellucci <bellucda@tiscali.it>
+ *
  */
 
 #include <linux/module.h>
@@ -1112,7 +1118,8 @@
 
 	for (i = 0; i < count; i += length) {
 		p = buffer_put_bytes(s->input, count - i, &length);
-		copy_from_user(p, buffer + i, length);
+		if (copy_from_user(p, buffer + i, length))
+			return -EFAULT;
 		if (s->input->length < s->input->size)
 			continue;
 		



--=-=-=--




