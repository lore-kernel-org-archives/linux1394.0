Message-ID: <3DB897F4.6030801@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: problems with rawiso api
References: <3DB476D8.7080509@keyww.com> <20021021205016.B6748@morpheus> <20021022014317.GH536@phunnypharm.org> <3DB58741.7040809@keyww.com> <20021022143023.A8080@morpheus> <3DB5AB07.2000309@keyww.com> <20021022173438.B8418@morpheus> <3DB5D259.2000008@keyww.com> <20021022192527.A8632@morpheus> <3DB6D62E.6010903@keyww.com> <20021023155206.C10268@morpheus>
Content-Type: multipart/mixed;
 boundary="------------060706020805040704030303"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 18:02:22 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------060706020805040704030303
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Thanks to lots of help from Dan Mass, I finally got the rawiso versions 
of the driver and libraw in place. Now I'm trying to write my nifty 
little send and get fixed strings programs--they're attached. They 
compile fine. But when I actually try to execute them... :( I get

raw1394_iso_recv_start: Innapropriate ioctl for device

(or ..._xmit_start for the other one, but some error)

Any ideas what gives here?

Thanks for any help.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------060706020805040704030303
Content-Type: text/x-csrc;
 name="howdyget.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdyget.c"

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>

int main(int argc, char **argv)
{
	raw1394handle_t handle;
	struct raw1394_iso_config config;
	struct raw1394_iso_status stat;
	unsigned count = 0;

	handle = raw1394_new_handle();
	if(!handle)
	{
		perror("raw1394_new_handle");
		return -1;
	}

	do
	{
		if (raw1394_get_port_info(handle, NULL, 0) < 0)
		{
			perror("raw1394_get_port_info");
			return 1;
        }
        raw1394_set_port(handle, 0);
	} while (errno == ESTALE);

	if(errno)
	{
		perror("raw1394_set_port");
		return 1;
	}

	config.buf_packets = 100;
	config.max_packet_size = 100;
	config.channel = 0;
	config.speed = RAW1394_ISO_SPEED_100;
	config.irq_interval = -1;
	
	if(raw1394_iso_recv_start(handle, &config))
	{
		perror("raw1394_iso_recv_start");
		return 1;
	}
	
	while(1)
	{

		raw1394_loop_iterate(handle);

		if(raw1394_iso_get_status(handle, &stat))
		{
			perror("raw1394_iso_get_status");
			return 1;
		}

		fprintf(stderr, "STATUS first_pkt %4u n_pkts %4u overflow %u first_packet_cycle %4u\n",
			stat.first_packet, stat.n_packets, stat.overflows,
			stat.first_packet_cycle);

		if(stat.overflows > 0)
		{
			fprintf(stderr, "UNDERFLOW\n");
			return -4;
		}

		if(!stat.n_packets)
		{
			unsigned int i;
			for(i = 0; i < stat.n_packets; i++)
			{
				struct raw1394_iso_packet_info *info;
				unsigned char* pData;
				unsigned int packet = (stat.first_packet + i) % stat.config.buf_packets;

				pData = raw1394_iso_packet_data(&stat, packet);
				info = raw1394_iso_packet_info(&stat, packet);

				write(STDOUT_FILENO, pData, info->len);
				
				stat.first_packet_cycle = (stat.first_packet_cycle + 1) % stat.config.buf_packets;
			}
			raw1394_iso_recv_consume(handle, stat.n_packets);
		}
	}
	return 0;
}

--------------060706020805040704030303
Content-Type: text/x-csrc;
 name="howdysend.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdysend.c"

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>

int main(int argc, char **argv)
{
	raw1394handle_t handle;
	struct raw1394_iso_config config;
	struct raw1394_iso_status stat;
	unsigned count = 0;

	handle = raw1394_new_handle();
	if(!handle)
	{
		perror("raw1394_new_handle");
		return -1;
	}

	do
	{
		if (raw1394_get_port_info(handle, NULL, 0) < 0)
		{
			perror("raw1394_get_port_info");
			return 1;
        }
        raw1394_set_port(handle, 0);
	} while (errno == ESTALE);

	if(errno)
	{
		perror("raw1394_set_port");
		return 1;
	}

	config.buf_packets = 100;
	config.max_packet_size = 100;
	config.channel = 0;
	config.speed = RAW1394_ISO_SPEED_100;
	config.irq_interval = -1;
	
	if(raw1394_iso_xmit_start(handle, &config))
	{
		perror("raw1394_iso_xmit_start");
		return 1;
	}
	
	while(1)
	{

		raw1394_loop_iterate(handle);

		if(raw1394_iso_get_status(handle, &stat))
		{
			perror("raw1394_iso_get_status");
			return 1;
		}

		fprintf(stderr, "STATUS first_pkt %4u n_pkts %4u overflow %u first_packet_cycle %4u\n",
			stat.first_packet, stat.n_packets, stat.overflows,
			stat.first_packet_cycle);

		if(stat.overflows > 0)
		{
			fprintf(stderr, "UNDERFLOW\n");
			return -4;
		}

		if(!stat.n_packets)
		{
			unsigned int i;
			for(i = 0; i < stat.n_packets; i++)
			{
				unsigned char* pData;
				struct raw1394_iso_packet_info *info;
				unsigned int packet = (packet + i) % stat.config.buf_packets;

				pData = raw1394_iso_packet_data(&stat, packet);
				sprintf((char*)pData, "Hello World %08X\n", count++);
				info = raw1394_iso_packet_info(&stat, packet);
				
				info->len = sizeof("Hello World 12345678\n");
				info->tag = 1;
				info->sy = 0;
				
				stat.first_packet_cycle = (stat.first_packet_cycle + 1) % stat.config.buf_packets;
			}
			raw1394_iso_xmit_produce(handle, stat.n_packets);
		}
	}
	return 0;
}

--------------060706020805040704030303--




