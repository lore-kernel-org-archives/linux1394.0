Date: Sun, 25 Mar 2007 23:12:49 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFC PATCH] ieee1394: document status of userspace ABIs
In-Reply-To: <tkrat.07f08a9148969fd3@s5r6.in-berlin.de>
Message-ID: <tkrat.0e35c67c65ab5464@s5r6.in-berlin.de>
References: <45FD1E68.7020203@gmail.com> <45FD35F6.6070206@s5r6.in-berlin.de>
	<45FD3FA2.9080601@gmail.com> <45FDB754.80307@s5r6.in-berlin.de>
	<20070318205643.786fc2bd.billfink@mindspring.com>
	<45FEF557.70509@s5r6.in-berlin.de>
	<20070320015121.d821ec16.billfink@mindspring.com>
	<tkrat.20a5b9adc39f0220@s5r6.in-berlin.de>
	<tkrat.07f08a9148969fd3@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: libdc1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
[resent because of typo in address at first attempt to post, grr...]

See linux/Documentation/ABI/README for levels of ABI stability.
http://lxr.linux.no/source/Documentation/ABI/

raw1394 does not have to be in ABI/stable because we maintain stability
via libraw1394.  Alas video1394 has always been exposed for direct usage
by application developers but there is at least libdc1394 as low-level
abstraction for IIDC applications.

Please comment and correct me where I'm wrong.


 Documentation/ABI/testing/raw1394   |    7 +++++++
 Documentation/ABI/testing/video1394 |    9 +++++++++
 2 files changed, 16 insertions(+)

Index: linux/Documentation/ABI/testing/raw1394
===================================================================
--- /dev/null
+++ linux/Documentation/ABI/testing/raw1394
@@ -0,0 +1,7 @@
+What:		raw1394 (a.k.a. "Raw IEEE1394 I/O support" for FireWire)
+Contact:	<linux1394-devel@lists.sourceforge.net>
+
+Description:	Never access raw1394 directly from application programs.
+		Use libraw1394 or/and higher-level libraries.
+
+Users:		libraw1394 <linux1394-devel@lists.sourceforge.net>
Index: linux/Documentation/ABI/testing/video1394
===================================================================
--- /dev/null
+++ linux/Documentation/ABI/testing/video1394
@@ -0,0 +1,9 @@
+What:		video1394 (a.k.a. "OHCI-1394 Video support" for FireWire)
+Contact:	<linux1394-devel@lists.sourceforge.net>
+
+Description:	Direct access to video1394 is discouraged.
+		Use libdc1394 or/and higher-level libraries.
+
+Users:		libdc1394 <libdc1394-devel@lists.sourceforge.net>
+		dvconnect (can be replaced by dvgrab which does not use video1394)
+		potentially lots of unknown in-house applications


-- 
Stefan Richter
-=====-=-=== --== ==--=
http://arcgraph.de/sr/




