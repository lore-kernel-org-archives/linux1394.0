Subject: Re: Incremental Bus Scan
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1064947182.6656.508.camel@stevek.sncorp.intranet.com>
References: <3F7765DB.1010801@bitplanet.net>
	 <1064798102.3556.123.camel@dell>  <3F788732.8090707@bitplanet.net>
	 <1064868442.6656.265.camel@stevek.sncorp.intranet.com>
	 <3F78B162.7030200@bitplanet.net>
	 <1064883610.6656.459.camel@stevek.sncorp.intranet.com>
	 <3F79BA9A.1000206@bitplanet.net>
	 <1064947182.6656.508.camel@stevek.sncorp.intranet.com>
Message-Id: <1065045998.6656.569.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-62PD9WDx9glHrkwc6bMN"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  1 15:08:06 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-62PD9WDx9glHrkwc6bMN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, 2003-09-30 at 11:39, Steve Kinneberg wrote:
> I haven't actually tried it out yet.  I do have an idea in mind for
> determining what happens when a bus reset is initiated during the 3
> phases of the bus reset.  Of course this would only test how a given PHY
> manufacturer implemented their chip.  If I get the chance to do this
> test, I'll be sure to report the results.

I've done some testing with initiating bus resets at near the same
time.  I've attached the code I used for testing.  The end result is
that there is a moment in time where a second bus reset can be initiated
but is not actually seen on the bus.

The key to the testing is the rohci program whose sole purpose is to
initiate a bus reset at a certain time.  The rohci program takes 2
parameters: first is the base address of the OHCI chip, second is a time
offset.  The rohci program directly reads the IsochronousCycleTimer
register and writes the PhyControl register.  It'll initiate the bus
reset when the seconds portion of the IsochronousCycleTimer register
modulo 16 is 0 plus the passed in offset.  This allows for simple
synchronization with issuing a bus reset from another machine also
running rohci.  It's not perfect but close enough for this test.

My test setup is 2 computers with OHCI adapters with a 6 port hub in
between (generates 2 selfid packets) and the attached code.

On one machine I always ran rohci with a time offset of 0 and varied the
offset of the other machine.

Case 1:  Resets very close - rohci with offset of 0x10:
One bus reset with both nodes having initiated_reset set to 1.

Raw output from node with offset of 0:
ieee1394: local PHY: 02
ieee1394: Node 00:  initiated_reset: 1
ieee1394:     sid: 807f895a
ieee1394: Node 01:  initiated_reset: 0
ieee1394:     sid: 813f81d5
ieee1394:     sid: 81816000
ieee1394: Node 02:  initiated_reset: 1
ieee1394:     sid: 827f8c5e


Case 2: Resets fairly far apart - rohci with offset of 0x1800:
Two bus resets with each node have initiated_reset set to 1 for their
respective resets.

Raw output from node with offset of 0:
ieee1394: local PHY: 00
ieee1394: Node 00:  initiated_reset: 1
ieee1394:     sid: 807f8c5a
ieee1394: Node 01:  initiated_reset: 0
ieee1394:     sid: 813f8195
ieee1394:     sid: 81817000
ieee1394: Node 02:  initiated_reset: 0
ieee1394:     sid: 827f895c
ieee1394: local PHY: 02
ieee1394: Node 00:  initiated_reset: 1
ieee1394:     sid: 807f895a
ieee1394: Node 01:  initiated_reset: 0
ieee1394:     sid: 813f81d5
ieee1394:     sid: 81816000
ieee1394: Node 02:  initiated_reset: 0
ieee1394:     sid: 827f8c5c


Case 3: Resets at the right time to cause problems - rohci with offset
of 0x100:
One bus reset with only the second bus reset initiator having
initiated_reset set to 1.

Raw output from node with offset of 0:
ieee1394: local PHY: 02
ieee1394: Node 00:  initiated_reset: 1
ieee1394:     sid: 807f895a
ieee1394: Node 01:  initiated_reset: 0
ieee1394:     sid: 813f81d5
ieee1394:     sid: 81816000
ieee1394: Node 02:  initiated_reset: 0
ieee1394:     sid: 827f8c5c


Basically, this shows that there is a possibility that an updated config
rom will not be read if the initiated_reset bit is used to determine
which node need to be checked.

A possible work around to ensure that the initiated_reset algorithm is
100% reliable is to have the node that issues a bus reset verify that
its own initiated_reset bit is set and issue another bus reset if it is
not.  This is only an idea and should probably be discussed further. 
Keep in mind that not everyone will do such a reset verification.


-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com

--=-62PD9WDx9glHrkwc6bMN
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=rohci.c
Content-Type: text/x-c; name=rohci.c; charset=

#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

#include <endian.h>
#include <byteswap.h>
#if __BYTE_ORDER == __LITTLE_ENDIAN
#define be32_to_cpu(quad)	bswap_32(quad)
#define cpu_to_be32(quad)	bswap_32(quad)
#define le32_to_cpu(quad)	(quad)
#define cpu_to_le32(quad)	(quad)
#else
#define be32_to_cpu(quad)	(quad)
#define cpu_to_be32(quad)	(quad)
#define le32_to_cpu(quad)	bswap_32(quad)
#define cpu_to_le32(quad)	bswap_32(quad)
#endif

#define failif(c, s) do{if(c){perror(s);exit(1);}}while(0)

void parse_args(int argc, char **argv, unsigned int *addr, unsigned int *offset)
{
    if(argc == 3)
    {
        *addr = strtoul(argv[1], NULL, 16);
        *offset = strtoul(argv[2], NULL, 16);
    }
    else
    {
        printf("rohci <addr> <offset>\n");
        exit(1);
    }

}

int main(int argc, char **argv)
{
    unsigned int addr, offset, truestart;
    int mfd;
    volatile unsigned int * volatile mem;

    parse_args(argc, argv, &addr, &offset);

    mfd = open("/dev/mem", O_RDWR);
    failif(mfd < 0, "opening /dev/mem");

    truestart = addr & (~0xfff);
    /* printf("start: %08x\n", truestart); */

    mem = mmap(0, 0x800, PROT_READ | PROT_WRITE, MAP_SHARED, mfd, truestart);
    failif(mem == (void*)-1 , "mapping memory region");

    while ((mem[0x0f0 / sizeof(u_int32_t)] & cpu_to_le32(0x1fff0000)) != 0 ||
           (le32_to_cpu(mem[0x0f0 / sizeof(u_int32_t)]) & 0xfffff) < offset);

    mem[0x0ec / sizeof(u_int32_t)] = cpu_to_le32(0x417f);

    fsync(mfd);

    munmap(mem, 0x800);
    close(mfd);
    return 0;
}


--=-62PD9WDx9glHrkwc6bMN
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=reset_test.patch
Content-Type: text/x-patch; name=reset_test.patch; charset=

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1065)
+++ ieee1394_core.c	(working copy)
@@ -229,6 +229,7 @@
                 if (!sid->extended) {
                         nodeid++;
                         esid_seq = 0;
+                        HPSB_ERR("Node %02x:  initiated_reset: %d", sid->phy_id, sid->initiated_reset);
                         
                         if (sid->phy_id != nodeid) {
                                 HPSB_INFO("SelfIDs failed monotony check with "
@@ -252,6 +253,7 @@
                         }
                         esid_seq++;
                 }
+                HPSB_ERR("    sid: %08x", be32_to_cpu(*((u32*)sid)));
                 sid++;
         }
         
@@ -368,6 +370,8 @@
 	if (!host->in_bus_reset)
 		HPSB_NOTICE("SelfID completion called outside of bus reset!");
 
+        HPSB_ERR("local PHY: %02x", phyid);
+
         host->node_id = LOCAL_BUS | phyid;
         host->is_root = isroot;
 
@@ -1212,7 +1216,6 @@
 	ieee1394_procfs_entry->owner = THIS_MODULE;
 #endif
 
-	init_hpsb_highlevel();
 	if (init_csr())
 		return -ENOMEM;
 
@@ -1291,6 +1294,7 @@
 /** highlevel.c **/
 EXPORT_SYMBOL(hpsb_register_highlevel);
 EXPORT_SYMBOL(hpsb_unregister_highlevel);
+EXPORT_SYMBOL(hpsb_allocate_and_register_addrspace);
 EXPORT_SYMBOL(hpsb_register_addrspace);
 EXPORT_SYMBOL(hpsb_unregister_addrspace);
 EXPORT_SYMBOL(hpsb_listen_channel);
@@ -1324,7 +1328,6 @@
 
 /** csr.c **/
 EXPORT_SYMBOL(hpsb_update_config_rom);
-EXPORT_SYMBOL(hpsb_get_config_rom);
 
 /** dma.c **/
 EXPORT_SYMBOL(dma_prog_region_init);

--=-62PD9WDx9glHrkwc6bMN--




