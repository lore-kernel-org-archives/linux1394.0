From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021028225631.A22518@morpheus>
References: <20021025233437.A15431@morpheus> <20021027171303.A19648@morpheus>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="5vNYLRcllDrimb99"
Content-Disposition: inline
In-Reply-To: <20021027171303.A19648@morpheus>; from dmaas@maasdigital.com on Sun, Oct 27, 2002 at 05:13:03PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 19:57:02 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--5vNYLRcllDrimb99
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

OK, the kernel part of rawiso has been merged. Unfortunately the code
doesn't actually do anything without the rawiso-enhanced libraw1394
=).

I am going out of town shortly; I'll tackle the libraw1394 merge when
I get back later this week.

In the meantime, if you are brave and want to test the code, get the
rawiso branch from libraw1394 SVN. Attached are sample programs for
sending and receiving DV.

Be aware that there are still some problems with
raw1394_iso_xmit_start() - it doesn't correctly pick an iso cycle if
you pass -1 as the starting cycle. You have to pick a cycle yourself
for it to work. (I'll fix this when I do the libraw1394 merge).

Also, raw1394_iso_recv_start() doesn't do start-on-cycle yet, and the
cycle and tag/sy fields passed to your receive handler will be
incorrect. (again, I'll fix these things ASAP)

Regards,
Dan

--5vNYLRcllDrimb99
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="dvin.c"

/*
  dvin.c

  Reception of DV video stream, using new rawiso API

  (c) 2002 Maas Digital LLC. 

  This program is free software; you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation; either version 2 of the License, or
  (at your option) any later version.

  This program is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.
  
  You should have received a copy of the GNU General Public License
  along with this program; if not, write to the Free Software Foundation,
  Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
*/

#include <raw1394.h>

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>
#include <errno.h>

static int recv_handler(raw1394handle_t handler, unsigned char *data,
			unsigned int len, unsigned char channel,
			unsigned char tag, unsigned char sy,
			unsigned int cycle, unsigned int dropped)
{
	static int packet_num = -1;

	if(dropped) {
		fprintf(stderr, "UNDERFLOW\n");
		exit(-4);
	}
	
	if(len != 488) {
		return 0;
	}

	if(packet_num == -1) {
		// wait for start of first complete frame
		if(data[8] != 0x1f || data[9] != 0x07)
			return 0;
		
		fprintf(stderr, "got first SOF\n");
		packet_num = 0;
	}

	// check for SOF
	if(packet_num == 0) {
		if(data[8] != 0x1f || data[9] != 0x07) {
			fprintf(stderr, "SOF missing!\n");
			exit(-5);
		}
	}

	write(1, data + 8, 480);
			
	packet_num++;
	if(packet_num >= 250)
		packet_num = 0;

	return 0;
}

int main(int argc, char *argv[])
{
	raw1394handle_t handle;

	handle = raw1394_new_handle();
	if(!handle) {
		perror("raw1394_new_handle");
		return -1;
	}

	do {
		int which_port = 0;
                if (raw1394_get_port_info(handle, NULL, 0) <= which_port) {
                        fprintf(stderr, "Port %d does not exist.\n",
                                which_port);
			return 1;
                }
		
                raw1394_set_port(handle, which_port);
        } while (errno == ESTALE);

	if(errno) {
		perror("raw1394_set_port");
		return 1;
	}

	if(raw1394_iso_recv_init(handle,
				 recv_handler,
				 8000,
				 488,
				 63,
				 1000)) {
		perror("raw1394_iso_recv_init");
		return 1;
	}

	if(raw1394_iso_recv_start(handle, -1)) {
		perror("raw1394_iso_recv_start");
		return 1;
	}
	
	while(1) {
		if(raw1394_loop_iterate(handle)) {
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	
	return 0;
}

--5vNYLRcllDrimb99
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="dvout.c"

/*
  dvout.c

  Transmission of DV stream, using new rawiso API

  (c) 2002 Maas Digital LLC. 

  This program is free software; you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation; either version 2 of the License, or
  (at your option) any later version.

  This program is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.
  
  You should have received a copy of the GNU General Public License
  along with this program; if not, write to the Free Software Foundation,
  Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
*/

#include <raw1394.h>

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>
#include <errno.h>

#define NTSC
//#define PAL

static int xmit_packet(raw1394handle_t handle, unsigned char *data,
		       unsigned int *len, unsigned char *tag,
		       unsigned char *sy, unsigned int cycle,
		       unsigned int dropped)
{
#ifdef NTSC	
	static const int cip_n = 68;
	static const int cip_d = 1068;
	static const int packets_per_frame = 250;
#else
	static const int cip_n = 1;
	static const int cip_d = 16;
	static const int packets_per_frame = 300;
#endif	
	static const int syt_offset = 3;

	static int cip_accum = 0;
	static int packet_num = 0;
	static int continuity_counter = 0;

	unsigned int ts;
	
	if(dropped) {
		fprintf(stderr, "UNDERFLOW\n");
		exit(-1);
	}

	// timestamp (first packet in frame only)
	if(packet_num == 0) {
		ts = cycle + syt_offset;
		if(ts > 8000)
			ts -= 8000;
		ts = (ts & 0xF) << 12;
	} else {
		ts = 0xFFFF;
	}

	// ISO header
	*tag = 1;
	*sy = 0;

	// CIP header
	data[0] = raw1394_get_local_id(handle);
	data[1] = 0x78;
	data[2] = 0x00;
	data[3] = continuity_counter;
	data[4] = 0x80;
#ifdef NTSC
	data[5] = 0x00;
#else
	data[5] = 0x80;
#endif
	data[6] = ts >> 8;
	data[7] = ts & 0xFF;

	// run num/denom algorithm
	if(cip_accum > (cip_d - cip_n)) {
		cip_accum -= (cip_d - cip_n);

		// empty packet
		*len = 8;
		return 0;
	}

	// else, full packet
	cip_accum += cip_n;

	if(read(0, data + 8, 480) != 480) {
		exit(0);
	}
	
	*len = 488;

	continuity_counter++;
	packet_num++;
	
	if(packet_num >= packets_per_frame) {
		// next frame
		packet_num = 0;
	}
	
	return 0;
}


int main(int argc, char *argv[])
{
	raw1394handle_t handle;

	handle = raw1394_new_handle();
	if(!handle) {
		perror("raw1394_new_handle");
		return -1;
	}

	do {
		int which_port = 0;
                if (raw1394_get_port_info(handle, NULL, 0) <= which_port) {
                        fprintf(stderr, "Port %d does not exist.\n",
                                which_port);
			return 1;
                }
		
                raw1394_set_port(handle, which_port);
        } while (errno == ESTALE);

	if(errno) {
		perror("raw1394_set_port");
		return 1;
	}

	if(raw1394_iso_xmit_init(handle,
				 xmit_packet,
				 1000,
				 488,
				 63,
				 RAW1394_ISO_SPEED_100,
				 -1)) {
		perror("raw1394_iso_xmit_init");
		return 1;
	}

	if(raw1394_iso_xmit_start(handle, 0, 50)) {
		perror("raw1394_iso_xmit_start");
		return 1;
	}

	while(1) {
		if(raw1394_loop_iterate(handle)) {
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	
	return 0;
}

--5vNYLRcllDrimb99--



