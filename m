Message-ID: <45FF8DE2.5080601@s5r6.in-berlin.de>
Date: Tue, 20 Mar 2007 08:31:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: more endianess annotations? (was Re: 1394 nasties on x86_64)
References: <20070319164509.0effdc8f.akpm@linux-foundation.org>
In-Reply-To: <20070319164509.0effdc8f.akpm@linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Morton wrote:
> drivers/firewire/fw-device.c: In function 'show_rom_index_attribute':
> drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
> drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
...
> drivers/firewire/fw-device-cdev.c: In function 'ioctl_get_info':
> drivers/firewire/fw-device-cdev.c:277: warning: comparison of distinct pointer types lacks a cast

Kristian,

while looking at this I wondered about the endianess of these:

struct fw_unit {
	struct device device;
	u32 *directory;
};

struct fw_csr_iterator {
	u32 *p;
	u32 *end;
};

Aren't they pointing to storage hanging off fw_device.config_rom?

struct fw_device {
...
	__be32 *config_rom;
...
};
-- 
Stefan Richter
-=====-=-=== --== =-=--
http://arcgraph.de/sr/



