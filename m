Subject: csr_dump
From: Steve Kinneberg <kberg@pobox.com>
Content-Type: multipart/mixed; boundary="=-2vizxFZPZaXXlWD+IBLO"
Message-Id: <1077952608.16817.91.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 27 23:28:59 2004
List-Id: <linux1394-devel.lists.sf.net>
To: Linux 1394 Devel <linux1394-devel@lists.sf.net>
Cc: Bob Gill <gillb4@telusplanet.net>, Ben Collins <bcollins@debian.org>

--=-2vizxFZPZaXXlWD+IBLO
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

All,
Recently, csr1212, the dynamic ConfigROM support code, has been added to
the trunk development line.  Apparently, a number of people are having
problems with it properly parsing the ConfigROMs of certain devices. 
Since I don't have access to all the possible devices, I have written
csr_dump to capture the entire contents of the ConfigROM.  It has the
ability to dump raw quadlets or parsed output using csr1212 to do the
work.  It can read the ConfigROMs from 1394 buses or from files.  To
help debug the problems csr1212 is having with these devices, I would
appreciate bug reports with the version of csr1212 you are having
problems with and the complete contents of the output file from the
following command:

csr_dump -r -o <filename>

The csr_dump.c file needs to be compiled with csr1212.c and csr1212.h,
and linked against a recent version of libraw1394.  The version of
csr1212 that csr_dump is compiled with does not matter when generating
raw output with the -r option.

The full usage information for csr_dump is listed below:

-h Simple usage help
-p Generate Parsed output (default)
-r Generate Raw output suitable for parsing later
-f read raw input from file instead of the FireWire bus
-o write output to file

If <filename> is "-", then stdin/stdout will be used.

"csr_dump -r -p" will generate both parsed and raw output.
If the "-f" option is used, the "-r" option will be ignored.

Enjoy,
-- 
Steve Kinneberg

--=-2vizxFZPZaXXlWD+IBLO
Content-Disposition: attachment; filename=csr_dump.c
Content-Type: text/x-c; name=csr_dump.c; charset=
Content-Transfer-Encoding: 7bit

#include <ctype.h>
#include <errno.h>
#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/poll.h>

#include "csr1212.h"

#define PARSED_OUTPUT	0x1
#define RAW_OUTPUT	0x2
#define FILE_INPUT	0x4
#define BUS_INPUT	0x8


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
        int r = 0;

	if (info)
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


void print_bus_info(FILE *out, struct csr1212_csr *csr)
{
	static const char *speed[] = { "S100", "S200", "S400", "S800", "S1600",
				       "S3200", "Out of Spec", "Out of Spec" };
	static const int max_rec[] = { 4, 64, 1024, 0 };
	u_int32_t bi = CSR1212_BE32_TO_CPU(csr->bus_info_data[2]);
	u_int64_t eui = ((u_int64_t)CSR1212_BE32_TO_CPU(csr->bus_info_data[3])) << 32 |
		CSR1212_BE32_TO_CPU(csr->bus_info_data[4]);

	fprintf(out, "IRMC = %d    CMC = %d    ISC = %d    BMC = %d    PMC = %d\n",
	       (bi>>31)&1, (bi>>30)&1, (bi>>29)&1, (bi>>28)&1, (bi>>27)&1);
	fprintf(out, "CYC_CLK_ACC = %d\n", (bi>>16)&0xff);
	fprintf(out, "MAX_REC = %x (%d bytes)    MAX_ROM = %x (%d bytes)\n",
	       (bi>>12)&0xf, 1 << (((bi>>12)&0xf) + 1),
	       (bi>>8)&0x3, max_rec[(bi>>8)&0x3]);
	fprintf(out, "GENERATION = %x    LINK_SPD = %x (%s)\n",
	       (bi>>4)&0xf, bi&0x7, speed[bi&0x7]);
	fprintf(out, "EUI = %016llx (Vendor = %06x)\n\n", eui,
	       CSR1212_BE32_TO_CPU(csr->bus_info_data[3]) >> 8);
}


void print_config_rom(FILE *out, struct csr1212_csr *csr, struct csr1212_keyval *kv,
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
		fprintf(out, "%s%04x: IMMEDIATE:  key = %02x   value = %06x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->value.immediate);
		break;

	case CSR1212_KV_TYPE_CSR_OFFSET:
		fprintf(out, "%s%04x: CSR OFFSET: key = %02x   value = %06x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->value.csr_offset);
		break;

	case CSR1212_KV_TYPE_LEAF:
		fprintf(out, "%s%04x: LEAF:       key = %02x   offset = %08x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->offset);
		fprintf(out, "%s%04x: len = %04x  (%d bytes)\n",
		       &spc[strlen(spc) - 4 - 4 * level],
		       kv->offset,
		       kv->value.leaf.len, kv->value.leaf.len * sizeof(quadlet_t));
		for (i = 0; i < (kv->value.leaf.len); i++) {
			u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[i]);
			char *c = (char*)&kv->value.leaf.data[i];
			fprintf(out, "%s%04x: data = %08x  %c%c%c%c\n",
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
			fprintf(out, "%s%04x: ROOT DIRECTORY:          offset = %08x\n",
			       &spc[strlen(spc) - 4 * level], pos, kv->offset);
		else
			fprintf(out, "%s%04x: DIRECTORY:  key = %02x   offset = %08x\n",
			       &spc[strlen(spc) - 4 * level], pos, kv->key.id, kv->offset);
		pos = kv->offset;
		fprintf(out, "%s%04x: len = %04x\n",
		       &spc[strlen(spc) - 4 - 4 * level],
		       pos,
		       kv->value.directory.len);
		csr1212_for_each_dir_entry(csr, kv2, kv, dentry) {
			pos += 4;
			print_config_rom(out, csr, kv2, level + 1, pos);
		}
		break;
	}
}


void print_help(char* progname)
{
	printf("%s [-h] [-p] [-r] [-f <filename>] [-o <filename>]\n\n"
	       "This program dumps the contents of a ConfigROM\n"
	       "    -h This help\n"
	       "    -p Generate Parsed output (default)\n"
	       "    -r Generate Raw output suitable for parsing later\n"
	       "    -f read raw input from file instead of the FireWire bus\n"
	       "    -o write output to file\n"
	       "If <filename> is \"-\", then stdin/stdout will be used.\n",
		progname);
	exit(1);
}


int parse_options(int argc, char **argv, FILE **infile, FILE **outfile)
{
	int i;
	int ret = BUS_INPUT;

	*infile = NULL;
	*outfile = stdout;

	for (i = 1; i < argc; i++) {
		if (!strncmp(argv[i], "-h", 2))
			print_help(argv[0]);
		if (!strncmp(argv[i], "-p", 2))
			ret |= PARSED_OUTPUT;
		if (!strncmp(argv[i], "-r", 2))
			ret |= RAW_OUTPUT;
		if (!strncmp(argv[i], "-f", 2)) {
			i++;
			if (i > argc)
				print_help(argv[0]);
			if (!strcmp("-", argv[i]))
				*infile = stdin;
			else
				*infile = fopen(argv[i], "r");
			if (!*infile) {
				perror("opening input file");
				exit(1);
			}
			ret &= ~BUS_INPUT;
			ret |= FILE_INPUT;
		}
		if (!strncmp(argv[i], "-o", 2)) {
			i++;
			if (i > argc)
				print_help(argv[0]);
			if (!strcmp("-", argv[i]))
				*outfile = stdout;
			else
				*outfile = fopen(argv[i], "w");
			if (!*outfile) {
				perror("opening output file");
				exit(1);
			}
		}
	}
	if ((ret & (RAW_OUTPUT | PARSED_OUTPUT)) == 0)
		ret |= PARSED_OUTPUT;
	return ret;
}




void do_file_input(int opts, FILE *in, FILE *out)
{
	struct csr1212_csr *csr = NULL;
	int sc;
	u_int32_t offset;
	u_int32_t data;
	char buf[80];

	while (!feof(in)) {
		fgets(buf, 80, in);
		sc = sscanf(buf, "R 0x%x: 0x%x", &offset, &data);

		if (sc != 2)
			continue;

		if (offset == 0x400) {
			if (csr && (csr1212_parse_csr(csr) == CSR1212_SUCCESS)) {
				fprintf(out, "================================================================\n\n");
				print_bus_info(out, csr);
				csr1212_get_keyval(csr, csr->root_kv);
				print_config_rom(out, csr, csr->root_kv, 0,
						 csr->root_kv->offset);
				csr1212_destroy_csr(csr);
				fprintf(out, "\n");
			}

			csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), NULL);
			if (csr) {
				memset(csr->cache_head->data, 0, 1024);
				csr->cache_head->filled_head = malloc(sizeof(struct csr1212_cache_region));
				if (csr->cache_head->filled_head) {
					memset(csr->cache_head->filled_head, 0,
					       sizeof(struct csr1212_cache_region));
					csr->cache_head->filled_head->offset_start = 0x400;
					csr->cache_head->filled_head->offset_end = 0x800;
					csr->cache_head->filled_tail = csr->cache_head->filled_head;
					csr->cache_head->len = 1024;
				}
			}
		}
		csr->cache_head->data[(offset - 0x400) / 4] = CSR1212_CPU_TO_BE32(data);
	}
	if (csr && (csr1212_parse_csr(csr) == CSR1212_SUCCESS)) {
		fprintf(out, "================================================================\n\n");
		print_bus_info(out, csr);
		csr1212_get_keyval(csr, csr->root_kv);
		print_config_rom(out, csr, csr->root_kv, 0,
				 csr->root_kv->offset);
		csr1212_destroy_csr(csr);
		fprintf(out, "\n");
	}
}


void do_bus_input(int opts, FILE *out)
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

	fprintf(out, "Cards found: %d\n\n", numcards);

        for (i = 0; i < numcards; i++) {
		handle = raw1394_new_handle_on_port(i);

		cr_info.handle = handle;

		if (!handle) {
			if (!errno) {
				fprintf(out, not_compatible);
			} else {
				perror("couldn't get handle");
				printf(not_loaded);
			}
			exit(1);
		}

		fprintf(out, "Card %d: %d nodes on bus, local ID is %d, IRM is %d\n\n",
		       i,
		       raw1394_get_nodecount(handle),
		       raw1394_get_local_id(handle) & 0x3f,
		       raw1394_get_irm_id(handle) & 0x3f);

		fprintf(out, "================================================================\n\n");

                for (j = 0; j < pinf[i].nodes; j++) {
			cr_info.id = 0xffc0 + j;
			fprintf(out, "Node 0x%04x\n\n", 0xffc0 + j);

			if (opts & RAW_OUTPUT) {
				int k;
				u_int32_t data;

				for (k = 0; k < 1024; k += 4) {
					int retry = 4;
					int r;

					do {
						r = raw1394_read(handle, 0xffc0 + j,
								 CSR1212_CONFIG_ROM_SPACE_BASE + k,
								 4, &data);
					} while (r && retry--);

					if (r)
						fprintf(out, "R 0x%04x: FAIL\n", 0x400 + k);
					else
						fprintf(out, "R 0x%04x: 0x%08x\n", 0x400 + k,
							CSR1212_BE32_TO_CPU(data));
				}
			}

			if (opts & PARSED_OUTPUT) {
				csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t),
							 &cr_info);
				if (csr && csr1212_parse_csr(csr) == CSR1212_SUCCESS) {
					print_bus_info(out, csr);
					print_config_rom(out, csr, csr->root_kv, 0,
							 csr->root_kv->offset);
					csr1212_destroy_csr(csr);
					fprintf(out, "\n");
				} else
					fprintf(out, "Repeater Node.\n\n");
			}

			fprintf(out, "----------------------------------------------------------------\n\n");
                }

		raw1394_destroy_handle(handle);
	}
}

int main(int argc, char **argv)
{
	FILE *in, *out;
	int opts;

	opts = parse_options(argc, argv, &in, &out);

	if (opts & BUS_INPUT)
		do_bus_input(opts, out);

	if (opts & FILE_INPUT)
		do_file_input(opts, in, out);

        return 0;
}


--=-2vizxFZPZaXXlWD+IBLO--


