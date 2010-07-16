Date: Fri, 16 Jul 2010 22:29:58 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: PHY packet reception test tool
In-Reply-To: <tkrat.59dee0979cf9dbb0@s5r6.in-berlin.de>
Message-ID: <tkrat.9faf60016e2eff87@s5r6.in-berlin.de>
References: <tkrat.59dee0979cf9dbb0@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

/*
 * PHY packet reception test
 *
 * Usage:
 *   - Compile with "gcc test-phy-packet-reception.c".
 *   - Run with "sudo ./a.out /dev/fw0" or with a different fw file.
 *   - It will log all PHY packets that fly by.
 *   - Quit with ^C.
 */

#include <fcntl.h>
#include <linux/firewire-cdev.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <sys/types.h>

static const char *etype_to_str(int etype)
{
	switch (etype) {
	case FW_CDEV_EVENT_BUS_RESET:			return "bus reset";
	case FW_CDEV_EVENT_RESPONSE:			return "response";
	case FW_CDEV_EVENT_REQUEST:			return "request";
	case FW_CDEV_EVENT_ISO_INTERRUPT:		return "iso irq";
	case FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED:	return "iso resource allocated";
	case FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED:	return "iso resource deallocated";
	case FW_CDEV_EVENT_REQUEST2:			return "request2";
	case FW_CDEV_EVENT_PHY_PACKET_SENT:		return "phy packet sent";
	case FW_CDEV_EVENT_PHY_PACKET_RECEIVED:		return "phy packet received";
	}
	return "unknown";
}

static const char *remote_command[] = {
	[0] = "NOP",
	[1] = "Transmit TX_DISABLE_NOTIFY then disable port",
	[2] = "Initiate suspend",
	[3] = "-undefined-",
	[4] = "Clear the port's Fault bit",
	[5] = "Enable port",
	[6] = "Resume port",
	[7] = "-undefined",
};

static const char *bridge_capabilities[] = {
	[0] = "none",
	[1] = "-reserved-",
	[2] = "Bridge portal (unchanged net topology)",
	[3] = "Bridge portal (changed net topology)",
};

static const char *speed_capabilities[] = {
	[0] = "S100",
	[1] = "S200",
	[2] = "S400",
	[3] = "beta",
};

static const char *power_class[] = {
	[0] = "+0W",
	[1] = "+15W",
	[2] = "+30W",
	[3] = "+45W",
	[4] = "-3W",
	[5] = "-reserved-",
	[6] = "-6W",
	[7] = "-10W",
};

static char ps(__u32 self_id_packet, int shift)
{
	static const char port_status[] = {'.', '-', 'p', 'c'};

	return port_status[self_id_packet >> shift & 3];
}

static void print_phy_packet(__u32 p, __u32 q)
{
	/* 1394 */
	__u32 id	= p >> 30;
	__u32 phy_id	= p >> 24 & 0x3f;
	__u32 r		= p >> 23 & 0x1;
	__u32 t		= p >> 22 & 0x1;
	__u32 ext_type	= p >> 18 & 0xf;

	/* VersaPHY */
	__u32 vp_label	= p >> 16 & 0x3fff;
	__u32 vp_bus	= p >> 24 & 0x3f;
	__u32 vp_phy_id	= p >> 16 & 0x3f;
	__u32 vp_tl	= p >> 10 & 0x3f;
	__u32 vp_rg_off	= p & 0xf;
	__u32 vp_pr_df	= q >>  8 & 0xfff;
	__u32 vp_blk_n	= q >> 24;
	__u32 vp_data	= q >>  8 & 0xff;
	__u32 vp_crc	= q & 0xff;

	if (id != 0)
		goto id1;

	if (r || t) {
		printf("phy config packet:");
		if (r)
			printf(" root_ID=%d", phy_id);
		if (t)
			printf(" gap_count=%d", p >> 16 & 0x3f);
		if (p & 0x000000ff) {
			printf(" MLP=%s", speed_capabilities[p >> 6 & 0x3]);
			printf(" L=%d", p >> 5 & 0x1);
			printf(" B=%d", p >> 4 & 0x1);
			printf(" Q=%d", p >> 3 & 0x1);
			printf(" P=%d", p >> 2 & 0x1);
			printf(" A=%d", p >> 1 & 0x1);
			printf(" N=%d", p & 0x1);
		}
		printf("\n");
		return;
	}
	switch (ext_type) {
	case 0x0:
		printf("ping packet: phy_id=%d\n", phy_id);
		return;
	case 0x1:
	case 0x5:
		printf("remote access packet, %s:",
		       ext_type == 1 ? "base" : "paged");
		printf(" phy_ID=%d", phy_id);
		printf(" page=%d", p >> 15 & 0x7);
		printf(" port=%d", p >> 11 & 0xf);
		printf(" reg=%d\n", p >> 8 & 0x7);
		return;
	case 0x3:
	case 0x7:
		printf("remote reply packet, %s:",
		       ext_type == 3 ? "base" : "paged");
		printf(" phy_ID=%d", phy_id);
		printf(" page=%d", p >> 15 & 0x7);
		printf(" port=%d", p >> 11 & 0xf);
		printf(" reg=%d",  p >>  8 & 0x7);
		printf(" data=%d\n", p & 0xff);
		return;
	case 0x8:
		printf("remote command packet:");
		printf(" phy_ID=%d", phy_id);
		printf(" port=%d", p >> 11 & 0xf);
		printf(" cmnd=%s\n", remote_command[p & 0x7]);
		return;
	case 0xa:
		printf("remote confirmation packet:");
		printf(" phy_ID=%d", phy_id);
		printf(" port=%d",	p >> 11 & 0xf);
		printf(" fault=%d",	p >> 7 & 0x1);
		printf(" connected=%d",	p >> 6 & 0x1);
		printf(" bias=%d",	p >> 5 & 0x1);
		printf(" disabled=%d",	p >> 4 & 0x1);
		printf(" ok=%d",	p >> 3 & 0x1);
		printf(" cmnd=%s\n", remote_command[p & 0x7]);
		return;
	case 0xe:
		printf("Loop test packet:");
		printf(" phy_ID=%d", phy_id);
		if (phy_id != 63)
			printf(" (should be 63");
		printf(" m=%s", p >> 7 & 0x1 ? "Test" : "Attach in progress");
		printf(" G=%d", p >> 6 & 0x1);
		printf(" test_value=%d\n", p & 0x3f);
		return;
	case 0xf:
		printf("resume packet:");
		printf(" phy_ID=%d\n", phy_id);
		return;
	default:
		printf("-unknown- (extended PHY?) packet\n");
		return;
	}
id1:
	if (id != 1)
		goto id2;

	if ((p & 0x00ffffff) == 0) {
		printf("link-on packet:");
		printf(" phy_ID=%d\n", phy_id);
		return;
	} else if ((p & 0x000003f0) == 0x000000e0) {
		printf("read request VP packet:");
		printf(" Dest_VP_Label=%d",	vp_label);
		printf(" tl=%d",		vp_tl);
		printf(" LReg_Off=%d",		vp_rg_off);
		printf(" Profile_Defined_Addr/Data=0x%06x", vp_pr_df);
		printf(" CRC=%d\n",		vp_crc);
		return;
	} else if ((p & 0x000003f0) == 0x000001e0) {
		printf("read response VP packet:");
		printf(" Source_VP_Label=%d",	vp_label);
		printf(" tl=%d",		vp_tl);
		printf(" LReg_Off=%d",		vp_rg_off);
		printf(" Profile_Defined_Addr/Data=0x%06x", vp_pr_df);
		printf(" CRC=%d\n",		vp_crc);
		return;
	} else if ((p & 0x000003f0) == 0x000002e0) {
		printf("write request VP packet:");
		printf(" Dest_VP_Label=%d",	vp_label);
		printf(" tl=%d",		vp_tl);
		printf(" LReg_Off=%d",		vp_rg_off);
		printf(" Profile_Defined_Addr/Data=0x%06x", vp_pr_df);
		printf(" CRC=%d\n",		vp_crc);
		return;
	} else if ((p & 0x000003f0) == 0x000003e0) {
		printf("write response VP packet:");
		printf(" Source_VP_Label=%d",	vp_label);
		printf(" tl=%d",		vp_tl);
		printf(" LReg_Off=%d",		vp_rg_off);
		printf(" Profile_Defined_Addr/Data=0x%06x", vp_pr_df);
		printf(" CRC=%d\n",		vp_crc);
		return;
	} else {
		printf("-unknown- (link-on?) packet\n");
		return;
	}
id2:
	if (id != 2)
		goto id3;

	if ((p >> 23 & 0x1) == 0) {
		printf("self-ID packet #0:");
		printf(" phy_ID=%d", phy_id);
		printf(" L=%d",		p >> 22 & 0x1);
		printf(" gap_cnt=%d",	p >> 16 & 0x3f);
		printf(" sp=%s",    speed_capabilities[p >> 14 & 0x3]);
		printf(" brdg=%s", bridge_capabilities[p >> 12 & 0x3]);
		printf(" c=%d",		p >> 11 & 0x1);
		printf(" pwr=%s",          power_class[p >>  8 & 0x7]);
		printf(" p0..p2=%c%c%c", ps(p, 6), ps(p, 4), ps(p, 2));
		printf(" i=%d",		p >>  1 & 0x1);
		printf(" m=%d\n",	p & 0x1);
		return;
	} else if ((p >> 20 & 0x7) == 0) {
		printf("self-ID packet #1:");
		printf(" phy_ID=%d", phy_id);
		printf(" p3..p10=%c%c%c%c%c%c%c%c",
		       ps(p, 16), ps(p, 14), ps(p, 12), ps(p, 10), ps(p, 8),
		       ps(p,  6), ps(p,  4), ps(p,  2));
		printf(" m=%d\n", p & 0x1);
		return;
	} else if ((p >> 20 & 0x7) == 1) {
		printf("self-ID packet #2:");
		printf(" phy_ID=%d", phy_id);
		printf(" p11..p15=%c%c%c%c%c",
		       ps(p, 16), ps(p, 14), ps(p, 12), ps(p, 10), ps(p, 8));
		return;
	} else {
		printf("-unknown- (self-ID?) packet\n");
		return;
	}
id3:
	if ((p & 0x00c003f0) == 0x000000e0) {
		printf("read request VP packet:");
		printf(" Bus=%d",			vp_bus);
		printf(" Dest_Physical_ID=%d",		vp_phy_id);
		printf(" tl=%d",			vp_tl);
		printf(" PReg_Off=%d",			vp_rg_off);
		printf(" Blk_Number=%d",		vp_blk_n);
		printf(" Num_Bytes=%d",			vp_data & 0xff);
		printf(" CRC=%d\n",			vp_crc);
		return;
	} else if ((p & 0x00c003f0) == 0x000001e0) {
		printf("read response VP packet:");
		printf(" Bus=%d",			vp_bus);
		printf(" Source_Physical_ID=%d",	vp_phy_id);
		printf(" tl=%d",			vp_tl);
		printf(" PReg_Off=%d",			vp_rg_off);
		printf(" Blk_Number=%d",		vp_blk_n);
		printf(" Data=0x%04x",			vp_data);
		printf(" CRC=%d\n",			vp_crc);
		return;
	} else if ((p & 0x00c003f0) == 0x000002e0) {
		printf("write request VP packet:");
		printf(" Bus=%d",			vp_bus);
		printf(" Dest_Physical_ID=%d",		vp_phy_id);
		printf(" tl=%d",			vp_tl);
		printf(" PReg_Off=%d",			vp_rg_off);
		printf(" Blk_Number=%d",		vp_blk_n);
		printf(" Data=0x%04x",			vp_data);
		printf(" CRC=%d\n",			vp_crc);
		return;
	} else if ((p & 0x00c003f0) == 0x000003e0) {
		printf("write response VP packet:");
		printf(" Bus=%d",			vp_bus);
		printf(" Source_Physical_ID=%d",	vp_phy_id);
		printf(" tl=%d",			vp_tl);
		printf(" PReg_Off=%d",			vp_rg_off);
		printf(" Blk_Number=%d",		vp_blk_n);
		printf(" Data=0x%04x",			vp_data);
		printf(" CRC=%d\n",			vp_crc);
		return;
	} else {
		printf(" -unkown- (VersaPHY?) packet\n");
		return;
	}
}

static void read_events(int fd)
{
	char buffer[1024];
	union fw_cdev_event *e = (void *)buffer;
	ssize_t s = sizeof buffer;
	__u32 p, q;

	for (;;) {
		memset(e, 0, s);
		s = read(fd, e, sizeof buffer);
		if (s < 0) {
			fprintf(stderr, "Failed read: %m\n");
			exit(1);
		}

		printf("* %s\n", etype_to_str(e->common.type));

		switch (e->common.type) {
		case FW_CDEV_EVENT_BUS_RESET:
			printf("  generation %d, %d nodes, "
			       "local node ID %04x\n",
			       e->bus_reset.generation,
			       (e->bus_reset.root_node_id & 63) + 1,
			       e->bus_reset.node_id);
			break;

		case FW_CDEV_EVENT_PHY_PACKET_RECEIVED:
			p = e->phy_packet.data[0];
			q = e->phy_packet.data[1];
			printf("  data = %08x", p);
			if (q != ~p)
				printf("/%08x", q);
			printf("\n  ");
			print_phy_packet(p, q);
			break;
		}
	}
}

static void cooked_ioctl(int fd, int req, void *arg)
{
	if (ioctl(fd, req, arg) < 0) {
		fprintf(stderr, "Failed ioctl 0x%02x: %m\n", req);
		exit(1);
	}
}

int main(int argc, char **argv)
{
	__u32 rom[5];
	struct fw_cdev_event_bus_reset reset;
	struct fw_cdev_get_info info = {
		.rom               = (unsigned long)rom,
		.rom_length        = sizeof(rom),
		.bus_reset         = (unsigned long)&reset,
		.bus_reset_closure = 0,
	};
	struct fw_cdev_receive_phy_packets receive;
	int fd;

	if (argc != 2) {
		fprintf(stderr, "Usage: %s /dev/fwX\n", argv[0]);
		exit(1);
	}

	fd = open(argv[1], O_RDWR);
	if (fd < 0) {
		fprintf(stderr, "Failed to open %s: %m\n", argv[1]);
		exit(1);
	}

	cooked_ioctl(fd, FW_CDEV_IOC_GET_INFO, &info);
	if (reset.node_id != reset.local_node_id) {
		fprintf(stderr, "Not a local node\n");
		return -1;
	}

	printf("Attached to card %d, generation %d, %d nodes, "
	       "local node ID %04x, EUI-64 %08x%08x. Press ^C to quit.\n\n",
	       info.card, reset.generation, (reset.root_node_id & 63) + 1,
	       reset.node_id, rom[3], rom[4]);

	cooked_ioctl(fd, FW_CDEV_IOC_RECEIVE_PHY_PACKETS, &receive);

	read_events(fd);
	close(fd);

	return 0;
}




