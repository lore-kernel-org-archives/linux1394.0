From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: Raw1394 big ARM blocks, ioctl and mmap access to it
Message-Id: <20030403201132.2e8f4e65.unrau@papillon.ru>
In-Reply-To: <20030403130951.GJ28258@phunnypharm.org>
References: <20030403183339.39445571.unrau@papillon.ru>
	<20030403130951.GJ28258@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  3 06:20:23 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> I want to make sure that in your patch you are
> not using virt_to_bus or bus_to_virt anywhere.
> If you are, your patch will be rejected outright.

I write dma_region like code/structure without
scatter/gather compatibility.
I use only:
   vmalloc_32()/vfree()
   mem_map_reserve()/mem_map_unreserve()
   vmalloc_to_page()
   do_mmap()/do_munmap()

> Also make sure any ioctl's you add are put in
> ieee1394-ioctl.h and follow the normal ioctl
> allocations. 

I add to ieee1394-ioctl.h

/* Raw1394's ARM interface */
#define RAW1394_IOC_ARM_SET_BUF		\
	_IOW ('#', 0x29, struct raw1394_arm_ioctl)
#define RAW1394_IOC_ARM_GET_BUF		\
	_IOWR('#', 0x2A, struct raw1394_arm_ioctl)
#define RAW1394_IOC_ARM_MMAP_BUF	\
	_IOWR('#', 0x2B, struct raw1394_arm_ioctl)
#define RAW1394_IOC_ARM_MUNMAP_BUF	\
	_IOWR('#', 0x2C, struct raw1394_arm_ioctl)

-- 

Unrau Alexander
Papillon Systems
ICQ#66740044



