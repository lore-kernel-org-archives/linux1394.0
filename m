Message-Id: <200304250151.h3P1p2bW024650@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] linux-2.4 ieee1394_types.h compile error
In-Reply-To: <20030424224320.GA740@phunnypharm.org>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1051235498=:20383"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 18:52:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1051235498=:20383
Content-Type: TEXT/plain; charset=us-ascii

On 24 Apr, Ben Collins wrote:
>> DECLARE_BITMAP() is not defined in most 2.4 kernels.

And so is CLEAR_BITMAP() which I forgot in the previous patch.
Correction attached.

> s/most/unrecent ones/
> 
> You are going to need recent 2.4.x kernels to compile ieee1394. I'm not
> applying the patch on the basis that we don't need the backwards
> compability.

I understand that compatibility cruft has to be minimized.

One deviate thought though: Most GNU/Linux OS distributions
that are available now and during the next few months (precisely:
all 2.4.18, 2.4.20, and 2.4.21-pre based distros, not 2.4.19
based ones) contain rather weak 1394 drivers. It is easier to
replace just their 1394 drivers and not the whole distro-specific
kernel. I think linux1394-895 could be used in all mentioned
kernels.
-- 
Stefan Richter
-=====-=--== -=-- ==--=
http://arcgraph.de/sr/

---1463798016-1804289383-1051235498=:20383
Content-Type: TEXT/plain; name="linux-2.4 ieee1394_types.h diff"
Content-Disposition: attachment; filename="linux-2.4 ieee1394_types.h diff"

--- ieee1394_types.h.orig	2003-04-24 22:23:56.000000000 +0200
+++ ieee1394_types.h	2003-04-25 03:47:06.000000000 +0200
@@ -22,7 +22,7 @@
 
 /* Transaction Label handling */
 struct hpsb_tlabel_pool {
-	DECLARE_BITMAP(pool, 64);
+	unsigned long pool[(64+BITS_PER_LONG-1)/BITS_PER_LONG];
 	spinlock_t lock;
 	u8 next;
 	u32 allocations;
@@ -31,7 +31,8 @@
 
 #define HPSB_TPOOL_INIT(_tp)			\
 do {						\
-	CLEAR_BITMAP((_tp)->pool, 64);		\
+	memset((_tp)->pool, 0,			\
+	  (64+BITS_PER_LONG-1)/BITS_PER_LONG*sizeof(unsigned long)); \
 	spin_lock_init(&(_tp)->lock);		\
 	(_tp)->next = 0;			\
 	(_tp)->allocations = 0;			\

---1463798016-1804289383-1051235498=:20383--



