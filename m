Subject: ieee1394 patch needed for 2.6.5-mc1
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Message-ID: <or3c76t50b.fsf@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 14 18:17:07 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain

CLEAR_BITMAP is gone there (as well as current Fedora Core Development
tree).  This patch fixes it.  I haven't tested whether it actually
works (I'm still using a 2.6.3ish tree that works reliably), but the
problem is present in both.

Hope this helps,


--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline; filename=ieee1394_types-bitmap-zero.patch

Index: ieee1394_types.h
===================================================================
--- ieee1394_types.h	(revision 1205)
+++ ieee1394_types.h	(working copy)
@@ -24,7 +24,7 @@
 
 #define HPSB_TPOOL_INIT(_tp)			\
 do {						\
-	CLEAR_BITMAP((_tp)->pool, 64);		\
+	bitmap_zero((_tp)->pool, 64);		\
 	spin_lock_init(&(_tp)->lock);		\
 	(_tp)->next = 0;			\
 	(_tp)->allocations = 0;			\

--=-=-=
Content-Type: text/plain


-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}

--=-=-=--



