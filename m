Date: Sat, 30 Jan 2010 16:15:16 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] doc: let "make clean" remove generated HTML files
In-Reply-To: <tkrat.28c514ef9534c863@s5r6.in-berlin.de>
Message-ID: <tkrat.339aeaafafb0f16c@s5r6.in-berlin.de>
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

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 doc/Makefile.am |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/doc/Makefile.am b/doc/Makefile.am
index 20e6cbc..011deba 100644
--- a/doc/Makefile.am
+++ b/doc/Makefile.am
@@ -7,7 +7,7 @@ man_MANS = testlibraw.1 sendiso.1 dumpiso.1 isodump.5
 # libraw1394 docbook documentation
 
 CLEANFILES = libraw1394.aux libraw1394.dvi libraw1394.log libraw1394.out \
-	libraw1394.tex libraw1394.pdf
+	libraw1394.tex libraw1394.pdf *.html
 
 MAINTAINERCLEANFILES = Makefile.in libraw1394.ps
 
-- 
Stefan Richter
-=====-==-=- ---= ====-
http://arcgraph.de/sr/




