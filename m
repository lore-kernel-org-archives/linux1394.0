Message-Id: <200306091938.h59JcNwV029434@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel preempt patch
In-Reply-To: <1051348224.22836.4.camel@ha008>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1055187583=:17685"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun  9 12:39:14 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1055187583=:17685
Content-Type: TEXT/plain; charset=us-ascii

On 26 Apr, Dan Dennedy wrote:
> I am unable to locate the original message regarding ieee1394
> compatibility with the kernel preempt patch. The solution is to add
> "#include <linux/sched.h>" to drivers/ieee1394/csr.h. I'll add this to
> Subversion as soon as I get my new desktop at work setup with svn or
> until someone beats me to it. 

Please add.
-- 
Stefan Richter
-=====-=--== -==- -=--=
http://arcgraph.de/sr/

---1463798016-1804289383-1055187583=:17685
Content-Type: TEXT/plain; name="csr.h_preempt.diff"
Content-Disposition: attachment; filename="csr.h_preempt.diff"

Index: branches/linux-2.4/csr.h
===================================================================
--- branches/linux-2.4/csr.h	(revision 950)
+++ branches/linux-2.4/csr.h	(working copy)
@@ -2,6 +2,10 @@
 #ifndef _IEEE1394_CSR_H
 #define _IEEE1394_CSR_H
 
+#ifdef CONFIG_PREEMPT
+#include <linux/sched.h>
+#endif
+
 #define CSR_REGISTER_BASE  0xfffff0000000ULL
 
 /* register offsets relative to CSR_REGISTER_BASE */
Index: branches/config-rom-2.4/csr.h
===================================================================
--- branches/config-rom-2.4/csr.h	(revision 950)
+++ branches/config-rom-2.4/csr.h	(working copy)
@@ -2,6 +2,10 @@
 #ifndef _IEEE1394_CSR_H
 #define _IEEE1394_CSR_H
 
+#ifdef CONFIG_PREEMPT
+#include <linux/sched.h>
+#endif
+
 #define CSR_REGISTER_BASE  0xfffff0000000ULL
 
 /* register offsets relative to CSR_REGISTER_BASE */

---1463798016-1804289383-1055187583=:17685--



