Message-Id: <200306192210.h5JMAInX008450@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Fix for preempt compiling not in yet (2.4)?
In-Reply-To: <1056050956.4999.4.camel@paragon.slim>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1056060706=:1398"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 15:11:22 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1056060706=:1398
Content-Type: TEXT/plain; charset=us-ascii

On 19 Jun, Jurgen Kramer wrote:
> I thought I saw something in list a couple of weeks ago about some
> #ifdefs in the IEEE1394 source specific for compiling with preemption.

That would be the posting of Dan Dennedy, April 26
http://sourceforge.net/mailarchive/message.php?msg_id=4432531

and of me, June 09 + June 11, with a trivial patch similar to
that below.

> It's not in the current 2.4 CVS version. Is this only included in
> the 2.5 version?
> 
> I am missing an #include <linux/sched.h> in csr.c

It is neither in branches/* nor in trunk.

> Maybe the same #ifdef construction as in 2.5 can be used for 2.4?

I guess the #include could be unconditional. I suggested
#ifdef CONFIG_PREEMPT more for the reason of self-documentation.
-- 
Stefan Richter
-=====-=--== -==- =--==
http://arcgraph.de/sr/

---1463798016-1804289383-1056060706=:1398
Content-Type: TEXT/plain; name="csr.h_preempt.diff"
Content-Disposition: attachment; filename="csr.h_preempt.diff"

Index: trunk/csr.h
===================================================================
--- trunk/csr.h	(revision 964)
+++ trunk/csr.h	(working copy)
@@ -2,6 +2,10 @@
 #ifndef _IEEE1394_CSR_H
 #define _IEEE1394_CSR_H
 
+#ifdef CONFIG_PREEMPT
+#include <linux/sched.h>
+#endif
+
 #define CSR_REGISTER_BASE  0xfffff0000000ULL
 
 /* register offsets relative to CSR_REGISTER_BASE */
Index: branches/linux-2.4/csr.h
===================================================================
--- branches/linux-2.4/csr.h	(revision 964)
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
--- branches/config-rom-2.4/csr.h	(revision 964)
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

---1463798016-1804289383-1056060706=:1398--



