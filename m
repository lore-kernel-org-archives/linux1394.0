Date: Mon, 19 Mar 2007 16:45:09 -0700
From: Andrew Morton <akpm@linux-foundation.org>
Subject: 1394 nasties on x86_64
Message-Id: <20070319164509.0effdc8f.akpm@linux-foundation.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

drivers/firewire/fw-device.c: In function 'show_rom_index_attribute':
drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
sound/core/control_compat.c: In function 'copy_ctl_value_from_user':
sound/core/control_compat.c:222: warning: 'count' may be used uninitialized in this function
drivers/firewire/fw-device-cdev.c: In function 'ioctl_get_info':
drivers/firewire/fw-device-cdev.c:277: warning: comparison of distinct pointer types lacks a cast



