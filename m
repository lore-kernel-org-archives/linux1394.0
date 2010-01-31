Date: Sun, 31 Jan 2010 12:24:56 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] Document contact address (linux1394-devel) more
	clearly
In-Reply-To: <tkrat.28c514ef9534c863@s5r6.in-berlin.de>
Message-ID: <tkrat.96949df81d438728@s5r6.in-berlin.de>
References: <C945C6FF-80E0-4D77-A2C9-F1E7E4DD8A4D@etit.tu-chemnitz.de>
	<4B5F2D5B.9050003@s5r6.in-berlin.de>
	<tkrat.28c514ef9534c863@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

Questions and patches should be posted to the list rather than just sent
as personal mail to Dan.  That way, more people can answer or review it
without Dan having to forward libraw1394 mails to the list all the time.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Applies after "update README: replace deprecated link to wiki".

 AUTHORS |    3 +++
 README  |   15 ++++++++++-----
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/AUTHORS b/AUTHORS
index 752cc4d..2d9f43a 100644
--- a/AUTHORS
+++ b/AUTHORS
@@ -1,3 +1,6 @@
+Send questions, bug reports, patches to:
+<linux1394-devel@lists.sourceforge.net>
+
 Maintainer: Dan Dennedy <dan@dennedy.org>
 
 Original author: Andreas Bombe <andreas.bombe@munich.netsurf.de>
diff --git a/README b/README
index 50f559b..1c59a12 100644
--- a/README
+++ b/README
@@ -54,10 +54,15 @@ have to include those into your build variables so that the build process
 correctly links with libraw1394.
 
 
-6. Maintainer
+6. Contact
 
-	Maintainer of libraw1394 is currently Dan Dennedy.  Send 
-suggestions, bug reports and fixes to linux1394-devel@lists.sourceforge.net  
-See the file AUTHORS for a complete list of contributors to libraw1394.
+	Send questions, suggestions, bug reports and patches to the mailing
+list linux1394-devel@lists.sourceforge.net  This list is open for posting
+without prior subscription, and replies will usually be Cc'd to you.
 
-Visit http://ieee1394.wiki.kernel.org/ for more information or to see what is new.
+	Maintainer of libraw1394 is currently Dan Dennedy.  See the file
+AUTHORS for a complete list of contributors to libraw1394.
+
+	Visit http://ieee1394.wiki.kernel.org/ for more information, including
+links to mailing list subscription interfaces, to list archives, and to the
+libraw1394 source repository.
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==-=- ---= =====
http://arcgraph.de/sr/




