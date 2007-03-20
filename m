Date: Tue, 20 Mar 2007 08:48:15 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 nasties on x86_64
In-Reply-To: <20070319164509.0effdc8f.akpm@linux-foundation.org>
Message-ID: <tkrat.1758514c0ec0d4fd@s5r6.in-berlin.de>
References: <20070319164509.0effdc8f.akpm@linux-foundation.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

Andrew Morton wrote:
> drivers/firewire/fw-device.c: In function 'show_rom_index_attribute':
> drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
> drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
> sound/core/control_compat.c: In function 'copy_ctl_value_from_user':
> sound/core/control_compat.c:222: warning: 'count' may be used uninitialized in this function
> drivers/firewire/fw-device-cdev.c: In function 'ioctl_get_info':
> drivers/firewire/fw-device-cdev.c:277: warning: comparison of distinct pointer types lacks a cast

Alas I don't have a 64bit box running yet but this will change RSN.

Kristian, does the below patch make sense?


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: fix compiler warnings on 64bit

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/fw-device.c
===================================================================
--- linux.orig/drivers/firewire/fw-device.c
+++ linux/drivers/firewire/fw-device.c
@@ -239,8 +239,8 @@ show_rom_index_attribute(struct device *
 	struct fw_device *device = fw_device(dev->parent);
 	struct fw_unit *unit = fw_unit(dev);
 
-	return snprintf(buf, PAGE_SIZE, "%d\n",
-			unit->directory - device->config_rom);
+	return snprintf(buf, PAGE_SIZE, "%ld\n",
+			(long int)(unit->directory - device->config_rom));
 }
 
 static struct device_attribute rom_index_attribute = {
Index: linux/drivers/firewire/fw-device-cdev.c
===================================================================
--- linux.orig/drivers/firewire/fw-device-cdev.c
+++ linux/drivers/firewire/fw-device-cdev.c
@@ -274,10 +274,11 @@ static int ioctl_get_info(struct client 
 
 	if (get_info.rom != 0) {
 		void __user *uptr = u64_to_uptr(get_info.rom);
-		size_t length = min(get_info.rom_length,
-				    client->device->config_rom_length * 4);
+		size_t want = get_info.rom_length;
+		size_t have = client->device->config_rom_length * 4;
 
-		if (copy_to_user(uptr, client->device->config_rom, length))
+		if (copy_to_user(uptr, client->device->config_rom,
+				 min(want, have)))
 			return -EFAULT;
 	}
 	get_info.rom_length = client->device->config_rom_length * 4;




-- 
Stefan Richter
-=====-=-=== --== =-=--
http://arcgraph.de/sr/




