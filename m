From: t-stop@gmx.de
MIME-Version: 1.0
Subject: small patch to libraw1394
Message-ID: <23563.1092061515@www6.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  9 07:26:03 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

today we realized a unitilized variable in libraw1394 that may cause
errors. The second patch is a deleteion of a string to string copy operation
where the source and the destination are the same pointer.
Could somebody apply this Patch to the CVS? I don't think it can harm
anything. Do you have any doubts?

best regards
Matthias Hänel


diff -ruN libraw20040809_src/src/main.c libraw20040809/src/main.c
--- libraw20040809_src/src/main.c	Tue Jul 22 16:54:19 2003
+++ libraw20040809/src/main.c	Mon Aug  9 16:02:46 2004
@@ -104,7 +104,7 @@
                 errno = 0;
                 return -1;
         }
-
+	memset(h->buffer,0x00,HBUF_SIZE);
         return req.generation;
 }
 
@@ -331,12 +331,14 @@
                 return -1;
         }
 
+	// uncommented since this is not necessary
+#if 0
         for (num = req.misc, khl = (struct raw1394_khost_list *)
int2ptr(req.recvb);
              num && maxports; num--, maxports--, pinf++, khl++) {
                 pinf->nodes = khl->nodes;
                 strcpy(pinf->name, khl->name);
         }
-
+#endif
         return req.misc;
 }
  




