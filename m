From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH 6/11] Lock initializer cleanup: Firewire
Message-ID: <20050201193036.GT18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050201192030.GN18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 11:33:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 ChangeSet
   2005/01/21 08:20:17-08:00 tglx@linutronix.de 
   [PATCH] Lock initializer cleanup: Firewire
   
   Use the new lock initializers DEFINE_SPIN_LOCK and DEFINE_RW_LOCK
   
   Signed-off-by: Thomas Gleixner <tglx@linutronix.de>
   Signed-off-by: Andrew Morton <akpm@osdl.org>
   Signed-off-by: Linus Torvalds <torvalds@osdl.org>
   Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: ieee1394/dv1394.c
===================================================================
--- ieee1394.orig/dv1394.c	2005-01-31 11:26:22.000000000 -0500
+++ ieee1394/dv1394.c	2005-01-31 12:33:17.000000000 -0500
@@ -177,7 +177,7 @@ static long dv1394_compat_ioctl(struct f
 
 /* list of all video_cards */
 static LIST_HEAD(dv1394_cards);
-static spinlock_t dv1394_cards_lock = SPIN_LOCK_UNLOCKED;
+static DEFINE_SPINLOCK(dv1394_cards_lock);
 
 /* translate from a struct file* to the corresponding struct video_card* */
 
Index: ieee1394/highlevel.c
===================================================================
--- ieee1394.orig/highlevel.c	2004-12-16 12:19:57.000000000 -0500
+++ ieee1394/highlevel.c	2005-01-31 12:33:17.000000000 -0500
@@ -43,9 +43,9 @@ static LIST_HEAD(hl_drivers);
 static DECLARE_RWSEM(hl_drivers_sem);
 
 static LIST_HEAD(hl_irqs);
-static rwlock_t hl_irqs_lock = RW_LOCK_UNLOCKED;
+static DEFINE_RWLOCK(hl_irqs_lock);
 
-static rwlock_t addr_space_lock = RW_LOCK_UNLOCKED;
+static DEFINE_RWLOCK(addr_space_lock);
 
 /* addr_space list will have zero and max already included as bounds */
 static struct hpsb_address_ops dummy_ops = { NULL, NULL, NULL, NULL };
Index: ieee1394/raw1394.c
===================================================================
--- ieee1394.orig/raw1394.c	2005-01-05 14:37:57.000000000 -0500
+++ ieee1394/raw1394.c	2005-01-31 12:33:17.000000000 -0500
@@ -71,7 +71,7 @@ printk(KERN_INFO "raw1394:" fmt "\n" , #
 
 static LIST_HEAD(host_info_list);
 static int host_count;
-static spinlock_t host_info_lock = SPIN_LOCK_UNLOCKED;
+static DEFINE_SPINLOCK(host_info_lock);
 static atomic_t internal_generation = ATOMIC_INIT(0);
 
 static atomic_t iso_buffer_size;



