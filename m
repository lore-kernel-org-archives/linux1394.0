From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 config rom update patches - take 2
Message-ID: <20040202184033.GA735@phunnypharm.org>
References: <20040114154412.GN507@phunnypharm.org> <1074100987.6574.327.camel@stevek.sncorp.intranet.com> <20040114172907.GA486@phunnypharm.org> <1075062046.17529.16.camel@dell.kberg.us> <20040125215639.GB585@phunnypharm.org> <1075068210.17529.18.camel@dell.kberg.us> <20040201193723.GB651@phunnypharm.org> <1075737482.3964.29.camel@dell.kberg.us> <20040202155430.GT651@phunnypharm.org> <1075744977.6592.330.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="PNTmBPCT7hxwcZjr"
Content-Disposition: inline
In-Reply-To: <1075744977.6592.330.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 10:51:03 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: , Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--PNTmBPCT7hxwcZjr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

> Is your sbp2 device one of those with unit-dirs in unit-dirs?  Does the
> attached test program see all the unit-dirs?  Compile it with a recent
> csr1212.[ch] and link it against libraw1394.

Here's the output. Had to modify it a little since it didn't really work
as-is with multiple cards (attached modified version). Once you
raw1394_set_port(), the "if" goes into a "connected" state, and as such
wont allow any further raw1394_set_port() calls.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/

--PNTmBPCT7hxwcZjr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=my1394-dump

Cards found: 2

Card 0: 1 nodes on bus, local ID is 0, IRM is 0

================================================================

Node 0xffc0

IRMC = 1    CMC = 1    ISC = 1    BMC = 0    PMC = 0
CYC_CLK_ACC = 0
MAX_REC = a (2048 bytes)    MAX_ROM = 0 (4 bytes)
GENERATION = 0    LINK_SPD = 2 (S400)
EUI = 0003bafffe09662e (Vendor = 0003ba)

0414: ROOT DIRECTORY:          offset = 00000414
    0414: len = 0003
    0418: IMMEDIATE:  key = 03   value = 080020
    041c: LEAF:       key = 01   offset = 00000424
        0424: len = 0006  (24 bytes)
        0428: data = 00000000  ....
        042c: data = 00000000  ....
        0430: data = 4c696e75  Linu
        0434: data = 78204f48  x OH
        0438: data = 43492d31  CI-1
        043c: data = 33393400  394.
    0420: IMMEDIATE:  key = 0c   value = 0083c0

----------------------------------------------------------------

Card 1: 3 nodes on bus, local ID is 2, IRM is 2

================================================================

Node 0xffc0

IRMC = 0    CMC = 0    ISC = 0    BMC = 0    PMC = 0
CYC_CLK_ACC = 255
MAX_REC = 5 (64 bytes)    MAX_ROM = 0 (4 bytes)
GENERATION = 0    LINK_SPD = 2 (S400)
EUI = 00d001020000270d (Vendor = 00d001)

0414: ROOT DIRECTORY:          offset = 00000414
    0414: len = 0006
    0418: IMMEDIATE:  key = 0c   value = 0083c0
    041c: IMMEDIATE:  key = 03   value = 00d001
    0420: LEAF:       key = 01   offset = 00000464
        0464: len = 0007  (28 bytes)
        0468: data = 00000000  ....
        046c: data = 00000000  ....
        0470: data = 56535420  VST 
        0474: data = 54454348  TECH
        0478: data = 4e4f4c4f  NOLO
        047c: data = 47494553  GIES
        0480: data = 494e432e  INC.
    0424: IMMEDIATE:  key = 04   value = 000001
    0428: LEAF:       key = 01   offset = 00000484
        0484: len = 0004  (16 bytes)
        0488: data = 00000000  ....
        048c: data = 00000000  ....
        0490: data = 00000052  ...R
        0494: data = 45562031  EV 1
    042c: DIRECTORY:  key = 11   offset = 00000430
        0430: len = 000c
        0434: IMMEDIATE:  key = 12   value = 00609e
        0438: IMMEDIATE:  key = 13   value = 010483
        043c: IMMEDIATE:  key = 3c   value = a0b837
        0440: CSR OFFSET: key = 14   value = 00c000
        0444: IMMEDIATE:  key = 3a   value = 001e08
        0448: IMMEDIATE:  key = 38   value = 00609e
        044c: IMMEDIATE:  key = 39   value = 0104d8
        0450: IMMEDIATE:  key = 3b   value = 000000
        0454: IMMEDIATE:  key = 3d   value = 000000
        0458: IMMEDIATE:  key = 14   value = 000000
        045c: IMMEDIATE:  key = 17   value = 000000
        0460: LEAF:       key = 01   offset = 00000498
            0498: len = 000a  (40 bytes)
            049c: data = 00000000  ....
            04a0: data = 00000000  ....
            04a4: data = 56535420  VST 
            04a8: data = 46554c4c  FULL
            04ac: data = 20484549   HEI
            04b0: data = 47485420  GHT 
            04b4: data = 46495245  FIRE
            04b8: data = 57495245  WIRE
            04bc: data = 20445249   DRI
            04c0: data = 56450000  VE..

----------------------------------------------------------------

Node 0xffc1

Repeater Node.

----------------------------------------------------------------

Node 0xffc2

IRMC = 1    CMC = 1    ISC = 1    BMC = 0    PMC = 0
CYC_CLK_ACC = 0
MAX_REC = b (4096 bytes)    MAX_ROM = 0 (4 bytes)
GENERATION = 0    LINK_SPD = 3 (S800)
EUI = 0800285600001c50 (Vendor = 080028)

0414: ROOT DIRECTORY:          offset = 00000414
    0414: len = 0003
    0418: IMMEDIATE:  key = 03   value = 080028
    041c: LEAF:       key = 01   offset = 00000424
        0424: len = 0006  (24 bytes)
        0428: data = 00000000  ....
        042c: data = 00000000  ....
        0430: data = 4c696e75  Linu
        0434: data = 78204f48  x OH
        0438: data = 43492d31  CI-1
        043c: data = 33393400  394.
    0420: IMMEDIATE:  key = 0c   value = 0083c0

----------------------------------------------------------------


--PNTmBPCT7hxwcZjr
Content-Type: text/x-csrc; charset=us-ascii
Content-Disposition: attachment; filename="csr_dump.c"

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

	raw1394_destroy_handle(handle);

	printf("Cards found: %d\n\n", numcards);

        for (i = 0; i < numcards; i++) {
		handle = raw1394_new_handle_on_port(i);

		if (!handle) {
			if (!errno) {
				printf(not_compatible);
			} else {
				perror("couldn't get handle");
				printf(not_loaded);
			}
			exit(1);
		}

		cr_info.handle = handle;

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

		raw1394_destroy_handle(handle);
	}

        return 0;
}


--PNTmBPCT7hxwcZjr--



