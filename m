From: Dan Maas <dmaas@maasdigital.com>
Subject: minor rawiso API changes
Message-ID: <20030115084443.A16263@morpheus>
References: <3E2480D2.1010006@keyww.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="n8g4imXOkfNTN/H1"
Content-Disposition: inline
In-Reply-To: <3E2480D2.1010006@keyww.com>; from tgriggs@keyww.com on Tue, Jan 14, 2003 at 01:27:46PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 05:45:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

--n8g4imXOkfNTN/H1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

As a result of some cleanup work I've done, the behavior of
'prebuffer_packets' has changed slightly. Before, prebuffer_packets
actually had no effect on the number of packets buffered before
starting DMA; in all cases the entire buffer was filled with packets
before starting DMA. 

Now, prebuffer_packets has more of an effect. (it's still not exact
with the streaming API, since you handler will be called more than
once before the kernel sees any of the packets). But, if you set it
too low you're likely to see dropped packets immediately.

So this is just a little warning - if you get dropped packets
immediately upon starting ISO transmission with the new code, try
setting prebuffer_packets to a higher value, or use the default of -1.

A similar thing has happened to irq_interval in the receive code. It
used to be that the "real" irq_interval was hard-wired to one page
worth of packets. Now, the irq_interval passed to recv_init() may
result in a larger "real" irq_interval. This might actually reduce
the chance of overflow, but it may also have a negative effect. You can
get the old behavior back by passing a small number like 1 or 2 for
irq_interval.

You'll see in raw1394.h I've done some work on a blocking-write()
API. I consider it "experimental" at this point, but it should
work... It's not very efficient though, it copies the packet data into
the DMA buffer, and it makes a trip into the kernel for each packet
sent.

I've attached an example program for the blocking-write() API. To use
it, you just pass NULL instead of a handler to xmit_init(). Then call
raw1394_iso_xmit_write() (NOT raw1394_iso_write(), that's the old API).

By default raw1394_iso_xmit_write() will sleep if no buffer space is
available. If you don't want to sleep, you can set the O_NONBLOCK flag
on the file descriptor (see the if(0) block in isowrite.c). In that
case xmit_write() will return -1 and set errno to EAGAIN if no buffer
space is available.

Note that you can't write a packet with xmit_write() that is larger
than the 'max_packet_size' value passed to xmit_init().

Along with xmit_write() I've added a new function called 
raw1394_iso_xmit_sync(). This flushes the buffer by waiting until
all queued packets have been transmitted.

Regards,
Dan


--n8g4imXOkfNTN/H1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="isowrite.c"

/*
  isowrite.c - blocking-write API demo
  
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

#include "raw1394.h"
#include <stdio.h>
#include <errno.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <stdlib.h>
#include <getopt.h>

/* parameters */
static unsigned int card = 0;
static unsigned int packetsize = 500;


static void parse_args(int argc, char **argv) {
	static const struct option options[] = {
		{"card", 1, 0, 'c'},
		{"packetsize", 1, 0, 'p'},
		{ 0, 0, 0, 0 }
	};

	int c, index;

	while((c = getopt_long(argc, argv, "c:p:", options, &index)) != -1) {
		switch(c) {
		case 'c': card = atoi(optarg); break;
		case 'p': packetsize = atoi(optarg); break;
		default: break;
		}
	}
}

int main(int argc, char **argv)
{
	raw1394handle_t handle;
	
	parse_args(argc, argv);

	if(packetsize > 4000) {
		fprintf(stderr, "packet size too large (>4000)\n");
		return -1;
	}

	printf("isowrite: card %u packetsize %u\n", card, packetsize);

	handle = raw1394_new_handle();
	if(!handle) {
		perror("raw1394_new_handle");
		return -1;
	}

	do {
		if(raw1394_get_port_info(handle, NULL, 0) < 0) {
			perror("raw1394_get_port_info");
			return -1;
		}
		raw1394_set_port(handle, card);
	} while (errno == ESTALE);

	if(errno) {
		perror("raw1394_set_port");
		return -1;
	}

	if(raw1394_iso_xmit_init(handle,
				 NULL,
				 500,
				 packetsize,
				 63,
				 RAW1394_ISO_SPEED_100,
				 1)) {
		perror("raw1394_iso_xmit_init");
		return -1;
	}

	if(raw1394_iso_xmit_start(handle, -1, 0)) {
		perror("raw1394_iso_xmit_start");
		return -1;
	}

	if(0) {
		fcntl(raw1394_get_fd(handle), F_SETFL,
		      fcntl(raw1394_get_fd(handle), F_GETFL) | O_NONBLOCK);
	}

	/* main loop */
	while(1) {
		unsigned char buf[4096];

		int nread = read(0, buf, packetsize);
		if(nread < 0) {
			perror("read");
			return -1;
		}

		if(nread == 0) {
			/* end of the file */
			if(raw1394_iso_xmit_sync(handle)) {
				perror("raw1394_iso_xmit_sync");
				return -1;
			}
			break;
		}

		if(raw1394_iso_xmit_write(handle, buf, nread, 1, 0)) {
			perror("raw1394_iso_write");
			return -1;
		}
	}
	
	return 0;
}

--n8g4imXOkfNTN/H1--



