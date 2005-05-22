Message-ID: <4290B930.9080808@cornell.edu>
From: "Benjamin K. Stuhl" <bks24@cornell.edu>
MIME-Version: 1.0
Subject: Re: Fix for furthur "no tlabel match" problems
References: <60708.71.240.242.38.1116373028.squirrel@71.240.242.38>
In-Reply-To: <60708.71.240.242.38.1116373028.squirrel@71.240.242.38>
Content-Type: multipart/mixed;
 boundary="------------030005090709090003090101"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 22 09:56:54 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------030005090709090003090101
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Benjamin Kojm Stuhl wrote:
> I apologize for jumping in without much background on the topic, but
> changes like this always make me nervious... anyways, I locally undid this
> change and put in some debug printfs, and I wonder if the root problem is
> actually that the timeout calculation in csr.c:calculate_expire() is
> incorrect. If I replace the entire calculation with
> 
> csr->expire = msecs_to_jiffies((csr->split_timeout_hi & 0x07) * 1000 +
> ((csr->split_timeout_lo >> 19) * 8));
> 
> (which should be correct, if I understood the comment correctly), I get a
> very different number (csr->expire = 6400 vs. 97 with the current
> calculation) and no "no tlabel match" errors or prematurely expired
> packets. Here's the patch (apply with -p1) (also attached, in case
> Cornell's webmail mangles the whitespace):

Bah, I shouldn't try to do math that late at night: I inverted a divide into a multiply,
so of course I got a different answer. But it might still be worth moving over to
msecs_to_jiffies, so here's a patch if anyone cares (it also has the bonus of actually
generating 100 msec timeouts, not 97 msec):

Index: ieee1394/csr.c
===================================================================
--- ieee1394/csr.c	(revision 1286)
+++ ieee1394/csr.c	(working copy)
@@ -160,21 +160,12 @@
  */
 static inline void calculate_expire(struct csr_control *csr)
 {
-	unsigned long units;
+	unsigned long msecs;

-	/* Take the seconds, and convert to units */
-	units = (unsigned long)(csr->split_timeout_hi & 0x07) << 13;
+	msecs = (csr->split_timeout_hi & 0x07) * 1000 + (csr->split_timeout_lo >> 19) / 8;
+	csr->expire = msecs_to_jiffies(msecs);

-	/* Add in the fractional units */
-	units += (unsigned long)(csr->split_timeout_lo >> 19);
-
-	/* Convert to jiffies */
-	csr->expire = (unsigned long)(units * HZ) >> 13UL;
-
-	/* Just to keep from rounding low */
-	csr->expire++;
-
-	HPSB_VERBOSE("CSR: setting expire to %lu, HZ=%u", csr->expire, HZ);
+	HPSB_VERBOSE("CSR: setting expire to %lu, (%lu msecs)", csr->expire, msecs);
 }


-- BKS

--------------030005090709090003090101
Content-Type: text/plain;
 name="ieee1394-fix-expiration.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="ieee1394-fix-expiration.patch"

Index: ieee1394/csr.c
===================================================================
--- ieee1394/csr.c	(revision 1286)
+++ ieee1394/csr.c	(working copy)
@@ -160,21 +160,12 @@
  */
 static inline void calculate_expire(struct csr_control *csr)
 {
-	unsigned long units;
+	unsigned long msecs;
 
-	/* Take the seconds, and convert to units */
-	units = (unsigned long)(csr->split_timeout_hi & 0x07) << 13;
+	msecs = (csr->split_timeout_hi & 0x07) * 1000 + (csr->split_timeout_lo >> 19) / 8;
+	csr->expire = msecs_to_jiffies(msecs);
 
-	/* Add in the fractional units */
-	units += (unsigned long)(csr->split_timeout_lo >> 19);
-
-	/* Convert to jiffies */
-	csr->expire = (unsigned long)(units * HZ) >> 13UL;
-
-	/* Just to keep from rounding low */
-	csr->expire++;
-
-	HPSB_VERBOSE("CSR: setting expire to %lu, HZ=%u", csr->expire, HZ);
+	HPSB_VERBOSE("CSR: setting expire to %lu, (%lu msecs)", csr->expire, msecs);
 }
 
 

--------------030005090709090003090101--



