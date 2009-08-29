Message-ID: <4A98E843.8000601@s5r6.in-berlin.de>
Date: Sat, 29 Aug 2009 10:35:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Accessing config ROM
References: <84F4D069F5EAC7185D6D45D2@[10.170.7.6]>
In-Reply-To: <84F4D069F5EAC7185D6D45D2@[10.170.7.6]>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> What's the preferred way to access the config ROM of a device?
> 
> I'm porting some Windows code and it's accessing a quadlet with a "model 
> ID" 52 bytes from the base of the config ROM to decide how that device will 
> communicate (ie. what firmware it has).

More general would be to parse the config ROM and look for a Model_ID 
entry.  Model_ID entries can be present in the root directory of the 
config ROM, in a unit directory, and/or in an instance directory.  The 
fixed offset from the Windows code is only reliable if all device 
firmware versions, past and future, happen to place the entry right at 
this offset.

> Right now it's doing a quadlet read 
> at that address. Is that region already cached and available through some 
> other means in Linux?

Are you working in kernelspace or userspace?

In kernelspace with the new driver stack, there is in 
include/linux/firewire.h:

struct fw_device {
	...
	u32 *config_rom;	/* unstructured ROM cache */
	...
	struct fw_attribute_group attribute_group; /* selected root
	directory entries, among them Model_ID, here called 'model' */
}

struct fw_unit {
	...
	u32 *directory;		/* unstructured ROM cache */
	struct fw_attribute_group attribute_group; /* selected root
	directory entries, among them Model_ID, here called 'model' */
}

In kernelspace with the old driver stack, there is in 
drivers/ieee1394/nodemgr.h:

struct node_entry {
	...
	struct csr1212_csr *csr;  /* structured config ROM cache */
};

struct unit_directory {
	...
	quadlet_t model_id;	/* Model_ID entry */
	...
	struct csr1212_keyval *ud_kv;	/* structured ROM cache */
	...
}

In userspace, you can use (a) sysfs, (c) the ioctl based 
<linux/firewire-cdev.h> interface, (d) libraw1394, (e) librom1394 on top 
of the new kernel driver stack, or (b) sysfs, (d) libraw1394, (e) 
librom1394 on top of the old kernel driver stack.

(a) Look for /sys/bus/firewire/devices/*/model.  This works with 
Model_ID in the root directory or in a unit directory.  Or take the 
entire config ROM from /sys/bus/firewire/devices/*/config_rom.  This is 
a series of quadlets in CPU endian byte order (host byte order).

(b) Only Model_IDs in unit directories are exposed.  Look for 
/sys/bus/ieee1394/devices/*/model_id.

(c) The FW_CDEV_IOC_GET_INFO ioctl can read the kernel's config ROM 
cache, again as an array of CPU endian quadlets.

(d) You need to run a quadlet read transaction to the offset of the 
entry (or multiple quadlet read transactions if you want to read the 
entire config ROM).  There is no way to get to the kernel's config ROM 
cache.

(e) AFAIR this one is for commonly found simple config ROM layouts.  I 
don't know if it could fit your needs.  It works through libraw1394 and 
therefore doesn't use the kernel's config ROM cache either.
-- 
Stefan Richter
-=====-==--= =--- ===-=
http://arcgraph.de/sr/



