Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <9cf03eb73df66cb0516a69fb81ec99ff@pocketinet.com>
Content-Type: multipart/mixed; boundary=Apple-Mail-1-260683205
From: Travis Griggs <tgriggs@pocketinet.com>
Subject: documentation nit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 13 10:56:49 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--Apple-Mail-1-260683205
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit

I note in the INSTALL instructions for libraw, that the description of 
"the simplest way to install the driver" leaves out the step of running 
autogen.sh. I modified the wording a little and am humbly submitting my 
diff. This was made from svn 154.

TIA

--
Travis Griggs
Objologist
"It had better be a pretty good meeting, to be better than no meeting
at all" -- Boyd K Packer


--Apple-Mail-1-260683205
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="INSTALL.diff"
Content-Disposition: attachment;
	filename=INSTALL.diff

Index: INSTALL
===================================================================
--- INSTALL	(revision 154)
+++ INSTALL	(working copy)
@@ -41,11 +41,12 @@
 
 The simplest way to compile this package is:
 
-  1. `cd' to the directory containing the package's source code and type
-     `./configure' to configure the package for your system.  If you're
-     using `csh' on an old version of System V, you might need to type
-     `sh ./configure' instead to prevent `csh' from trying to execute
-     `configure' itself.
+  1. `cd' to the directory containing the package's source code. Type
+     `./autogen.sh' which will generate the configure script using
+     autoconf. Then type `./configure' to configure the package for
+     your system.  If you're using `csh' on an old version of System V,
+     you might need to type `sh ./configure' instead to prevent `csh'
+     from trying to execute `configure' itself.
 
      Running `configure' takes awhile.  While running, it prints some
      messages telling which features it is checking for.

--Apple-Mail-1-260683205--




