Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040202155430.GT651@phunnypharm.org>
References: <20040114141226.GD507@phunnypharm.org>
	 <1074098332.6574.287.camel@stevek.sncorp.intranet.com>
	 <20040114154412.GN507@phunnypharm.org>
	 <1074100987.6574.327.camel@stevek.sncorp.intranet.com>
	 <20040114172907.GA486@phunnypharm.org>
	 <1075062046.17529.16.camel@dell.kberg.us>
	 <20040125215639.GB585@phunnypharm.org>
	 <1075068210.17529.18.camel@dell.kberg.us>
	 <20040201193723.GB651@phunnypharm.org>
	 <1075737482.3964.29.camel@dell.kberg.us>
	 <20040202155430.GT651@phunnypharm.org>
Message-Id: <1075744977.6592.330.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-MzSlCH94V7v2ASiSX3wP"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 10:04:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: , Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-MzSlCH94V7v2ASiSX3wP
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, 2004-02-02 at 07:54, Ben Collins wrote:
> On Mon, Feb 02, 2004 at 07:58:02AM -0800, Steve Kinneberg wrote:
> > On Sun, 2004-02-01 at 11:37, Ben Collins wrote:
> > > I've committed things to svn now. Mind taking a look at the problem
> > > where unit-dirs aren't getting scanned? I traced nodemgr's scan and it
> > > is only seeing entries for CSR1212_KV_ID_VENDOR, CSR1212_KV_ID_VERSION,
> > > and CSR1212_KV_ID_DESCRIPTOR in csr1212_for_each_dir_entry().
> > > 
> > > Somehow the entries aren't in the list that csr1212 produces.
> > 
> > Strange, I tried an sbp2 drive last night with trunk revision 1118 and
> > it worked fine.  The sbp2 driver loaded automatically, and I could mount
> > the drive and peruse through the directories.  There is a problem
> > fw_attr_td() macro, however, so entries for vendor_name and model_name
> > don't appear in sysfs.
> 
> I'm not getting anything, and it worked prior to the config-rom patch.
> Even if I load sbp2 manually, nothing gets probed. Maybe your config-rom
> stuff doesn't work well with something particular about my device? The
> nodes are all probed, but no unit-dir for the sbp2 device like there
> should be.

Is your sbp2 device one of those with unit-dirs in unit-dirs?  Does the
attached test program see all the unit-dirs?  Compile it with a recent
csr1212.[ch] and link it against libraw1394.

> 
> Do you have a fix for the fw_attr_td() macro?

Not yet.  I'll try looking at it tonight.


-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com


--=-MzSlCH94V7v2ASiSX3wP
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=csr_dump.c
Content-Type: text/x-c; name=csr_dump.c; charset=

#include <ctype.h>
#include <errno.h>
#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/poll.h>

#include "csr1212.h"


struct cr_test_info {
	raw1394handle_t handle;
	u_int16_t id;
};

#define TESTADDR (CSR_REGISTER_BASE + CSR_CYCLE_TIME)

const char not_compatible[] = "\
This libraw1394 does not work with your version of Linux. You need a different\n\
version that matches your kernel (see kernel help text for the raw1394 option to\n\
find out which is the correct version).\n";

const char not_loaded[] = "\
This probably means that you don't have raw1394 support in the kernel or that\n\
you haven't loaded the raw1394 module.\n";

int csr_read(struct csr1212_csr *csr, u_int64_t addr, u_int16_t length, void *buf, void *private)
{
	struct cr_test_info *info = (struct cr_test_info*)csr->private;
        int r;

	r = raw1394_read(info->handle, info->id, addr, length, buf);

        return r;

}

int get_max_rom(u_int32_t *bus_info, void *private)
{
	return (CSR1212_BE32_TO_CPU(bus_info[2]) >> 8) & 0x3;
}

static struct cr_test_info cr_info;
static struct csr1212_bus_ops csr_ops = {
	.bus_read = csr_read,
	.get_max_rom = get_max_rom,
	.allocate_addr_range = NULL,
	.release_addr = NULL,
};


void print_bus_info(struct csr1212_csr *csr)
{
	static const char *speed[] = { "S100", "S200", "S400", "S800", "S1600",
				       "S3200", "Out of Spec", "Out of Spec" };
	static const int max_rec[] = { 4, 64, 1024, 0 };
	u_int32_t bi = CSR1212_BE32_TO_CPU(csr->bus_info_data[2]);
	u_int64_t eui = ((u_int64_t)CSR1212_BE32_TO_CPU(csr->bus_info_data[3])) << 32 |
		CSR1212_BE32_TO_CPU(csr->bus_info_data[4]);

	printf("IRMC = %d    CMC = %d    ISC = %d    BMC = %d    PMC = %d\n",
	       (bi>>31)&1, (bi>>30)&1, (bi>>29)&1, (bi>>28)&1, (bi>>27)&1);
	printf("CYC_CLK_ACC = %d\n", (bi>>16)&0xff);
	printf("MAX_REC = %x (%d bytes)    MAX_ROM = %x (%d bytes)\n",
	       (bi>>12)&0xf, 1 << (((bi>>12)&0xf) + 1),
	       (bi>>8)&0x3, max_rec[(bi>>8)&0x3]);
	printf("GENERATION = %x    LINK_SPD = %x (%s)\n",
	       (bi>>4)&0xf, bi&0x7, speed[bi&0x7]);
	printf("EUI = %016llx (Vendor = %06x)\n\n", eui,
	       CSR1212_BE32_TO_CPU(csr->bus_info_data[3]) >> 8);
}


void print_config_rom(struct csr1212_csr *csr, struct csr1212_keyval *kv,
		      int level, int pos)
{
	static const char spc[] = "                                                                                                    ";
	struct csr1212_keyval *kv2;
	struct csr1212_dentry *dentry;
	int i;

	if (level > 32)
		level = 32;

	switch (kv->key.type) {
	case CSR1212_KV_TYPE_IMMEDIATE:
		printf("%s%04x: IMMEDIATE:  key = %02x   value = %06x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->value.immediate);
		break;

	case CSR1212_KV_TYPE_CSR_OFFSET:
		printf("%s%04x: CSR OFFSET: key = %02x   value = %06x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->value.csr_offset);
		break;

	case CSR1212_KV_TYPE_LEAF:
		printf("%s%04x: LEAF:       key = %02x   offset = %08x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->offset);
		printf("%s%04x: len = %04x  (%d bytes)\n",
		       &spc[strlen(spc) - 4 - 4 * level],
		       kv->offset,
		       kv->value.leaf.len, kv->value.leaf.len * sizeof(quadlet_t));
		for (i = 0; i < (kv->value.leaf.len); i++) {
			u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[i]);
			char *c = (char*)&kv->value.leaf.data[i];
			printf("%s%04x: data = %08x  %c%c%c%c\n",
			       &spc[strlen(spc) - 4 - 4 * level],
			       kv->offset + sizeof(quadlet_t) * (i + 1),
			       d,
			       isprint(c[0]) ? c[0] : '.',
			       isprint(c[1]) ? c[1] : '.',
			       isprint(c[2]) ? c[2] : '.',
			       isprint(c[3]) ? c[3] : '.');
		}
		break;

	case CSR1212_KV_TYPE_DIRECTORY:
		if (kv == csr->root_kv)
			printf("%s%04x: ROOT DIRECTORY:          offset = %08x\n",
			       &spc[strlen(spc) - 4 * level], pos, kv->offset);
		else
			printf("%s%04x: DIRECTORY:  key = %02x   offset = %08x\n",
			       &spc[strlen(spc) - 4 * level], pos, kv->key.id, kv->offset);
		pos = kv->offset;
		printf("%s%04x: len = %04x\n",
		       &spc[strlen(spc) - 4 - 4 * level],
		       pos,
		       kv->value.directory.len);
		csr1212_for_each_dir_entry(csr, kv2, kv, dentry) {
			pos += 4;
			print_config_rom(csr, kv2, level + 1, pos);
		}
		break;
	}
}


int main(int argc, char **argv)
{
        raw1394handle_t handle;
        int i, j, numcards;
        struct raw1394_portinfo pinf[16];

	struct csr1212_csr *csr;

        handle = raw1394_new_handle();

        if (!handle) {
                if (!errno) {
                        printf(not_compatible);
                } else {
                        perror("couldn't get handle");
                        printf(not_loaded);
                }
                exit(1);
        }

        numcards = raw1394_get_port_info(handle, pinf, 16);
        if (numcards < 0) {
                perror("couldn't get card info");
                exit(1);
        }

        if (!numcards) {
		printf("No cards found.");
                exit(0);
        }

	cr_info.handle = handle;

        for (i = 0; i < numcards; i++) {
		if (raw1394_set_port(handle, i) < 0) {
			perror("couldn't set port");
			exit(1);
		}

		printf("Card %d: %d nodes on bus, local ID is %d, IRM is %d\n\n",
		       i,
		       raw1394_get_nodecount(handle),
		       raw1394_get_local_id(handle) & 0x3f,
		       raw1394_get_irm_id(handle) & 0x3f);

		printf("================================================================\n\n");

                for (j = 0; j < pinf[i].nodes; j++) {
			cr_info.id = 0xffc0 + j;
			printf("Node 0x%04x\n\n", cr_info.id);

			csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), &cr_info);
			if (csr1212_parse_csr(csr) == CSR1212_SUCCESS) {
				print_bus_info(csr);
				print_config_rom(csr, csr->root_kv, 0, csr->root_kv->offset);
				csr1212_destroy_csr(csr);
				printf("\n");
			} else
				printf("Repeater Node.\n\n");

			printf("----------------------------------------------------------------\n\n");
                }
	}

        return 0;
}


--=-MzSlCH94V7v2ASiSX3wP--




