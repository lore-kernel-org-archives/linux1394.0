Date: Sun, 5 Feb 2012 19:35:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH linux-3.0.19] firewire: cdev: fix 32 bit userland on 64 bit
	kernel compat corner cases
Message-ID: <20120205193550.4952815c@stein>
In-Reply-To: <4F2EB196.4010306@ladisch.de>
References: <CADmzSSh_gRKxjGNk7c938mhZQhe3N-18KJrqq4UpG8L6FcCQDQ@mail.gmail.com>
	<4E415305.3040404@ladisch.de> <4E4159D1.9020208@ladisch.de>
	<20110809221719.74e29be5@stein> <4E4231DF.2060303@ladisch.de>
	<20110810163444.768d583d@stein> <4E42BA4D.7080203@ladisch.de>
	<20110810234635.11ea2ea1@stein> <20110811000604.4a5ec5b7@stein>
	<20120205163026.526ed56a@stein> <4F2EB196.4010306@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stable@kernel.org
Cc: linux1394-devel@lists.sourceforge.net

Date: Thu, 11 Aug 2011 00:06:04 +0200

commit 9c1176b6a28850703ea6e3a0f0c703f6d6c61cd3 upstream.

Clemens points out that we need to use compat_ptr() in order to safely
cast from u64 to addresses of a 32-bit usermode client.

Before, our conversion went wrong
  - in practice if the client cast from pointer to integer such that
    sign-extension happened, (libraw1394 and libdc1394 at least were not
    doing that, IOW were not affected)
or
  - in theory on s390 (which doesn't have FireWire though) and on the
    tile architecture, regardless of what the client does.
The bug would usually be observed as the initial get_info ioctl failing
with "Bad address" (EFAULT).

Reported-by: Carl Karsten <carl@personnelware.com>
Reported-by: Clemens Ladisch <clemens@ladisch.de>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/core-cdev.c |   24 +++++++++++++++++++++---
 1 files changed, 21 insertions(+), 3 deletions(-)

Another fix from 3.1; it's applicable to 2.6.36.y...3.0.y.

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index e6ad3bb..4799393 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -216,15 +216,33 @@ struct inbound_phy_packet_event {
 	struct fw_cdev_event_phy_packet phy_packet;
 };
 
-static inline void __user *u64_to_uptr(__u64 value)
+#ifdef CONFIG_COMPAT
+static void __user *u64_to_uptr(u64 value)
+{
+	if (is_compat_task())
+		return compat_ptr(value);
+	else
+		return (void __user *)(unsigned long)value;
+}
+
+static u64 uptr_to_u64(void __user *ptr)
+{
+	if (is_compat_task())
+		return ptr_to_compat(ptr);
+	else
+		return (u64)(unsigned long)ptr;
+}
+#else
+static inline void __user *u64_to_uptr(u64 value)
 {
 	return (void __user *)(unsigned long)value;
 }
 
-static inline __u64 uptr_to_u64(void __user *ptr)
+static inline u64 uptr_to_u64(void __user *ptr)
 {
-	return (__u64)(unsigned long)ptr;
+	return (u64)(unsigned long)ptr;
 }
+#endif /* CONFIG_COMPAT */
 
 static int fw_device_op_open(struct inode *inode, struct file *file)
 {
-- 
1.7.3.4


-- 
Stefan Richter
-=====-===-- --=- --=-=
http://arcgraph.de/sr/



