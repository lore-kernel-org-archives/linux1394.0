Subject: [PATCH] fix crash on `modprobe ohci1394; modprobe -r ohci1394'
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Message-ID: <orn04eou7n.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 12 13:36:18 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: arjanv@redhat.com, davej@redhat.com

--=-=-=
Content-Type: text/plain

If you rmmod ohci1394 before the delayed reset runs, the kernel oopses
when it attempts to run delayed_reset_bus() after it was unloaded.

This patch fixes this problem, that occurs very often when Kudzu
probes for firewire controllers.


--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline;
  filename=ieee1394-aoliva-del-host-timer.patch

Index: hosts.c
===================================================================
--- hosts.c	(revision 1207)
+++ hosts.c	(working copy)
@@ -187,6 +187,9 @@
 void hpsb_remove_host(struct hpsb_host *host)
 {
         host->is_shutdown = 1;
+
+	del_timer_sync(&host->delayed_reset);
+
         host->driver = &dummy_driver;
 
         highlevel_remove_host(host);

--=-=-=
Content-Type: text/plain


-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}

--=-=-=--



