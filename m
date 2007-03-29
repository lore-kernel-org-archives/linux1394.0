Message-ID: <460B72BC.3090902@joow.be>
Date: Thu, 29 Mar 2007 10:03:08 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Reg. Mutiple Channel Recv Mode.
References: <A23A58A8CC5ED24EB7A3A44D059C0DD330033A@blr-m3-msg.wipro.com>	<59ad55d30703280859i19b1075bxd7209384f8c4c1ef@mail.gmail.com>	<460AA2E6.9000807@joow.be>
	<A23A58A8CC5ED24EB7A3A44D059C0DD330033F@blr-m3-msg.wipro.com>
In-Reply-To: <A23A58A8CC5ED24EB7A3A44D059C0DD330033F@blr-m3-msg.wipro.com>
Content-Type: multipart/mixed; boundary="------------060104080100090804030103"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dilip.vamanan@wipro.com
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------060104080100090804030103
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit

dilip.vamanan@wipro.com wrote:
> 
>  Now has anybody actually tried listening to two channels and suceeded 
> ?. I am sorry, i couldnt find any information regarding any projects 
> which has used the same also.

I have this laying around...

Pieter


> 
> Kristian has suggested me to go with two handlers. The risk of DMA 
> getting filled up is also there then.
> 
> Regards,
>           Dilip
> 
>  
> 
> -----Original Message-----
> From: Pieter Palmers [mailto:pieterp@joow.be]
> Sent: Wed 3/28/2007 10:46 PM
> To: Kristian Høgsberg
> Cc: Dilip Vamanan (WT01 - Embedded Systems); 
> linux1394-devel@lists.sourceforge.net; linux1394-user@lists.sourceforge.net
> Subject: Re: Reg. Mutiple Channel Recv Mode.
> 
> Kristian Høgsberg wrote:
> 
>  >On 3/28/07, dilip.vamanan@wipro.com <dilip.vamanan@wipro.com> wrote:
>  > 
>  >
>  >> Hello Friends,
>  >>
>  >>      I am planning to use the linux1394 drivers for hobby project. I
>  >>receive the Isochronous data coming from the AV harddisk using
>  >>"raw1394_iso_recv_init", DMA receive Mode. The driver behaves 
> perfectly and
>  >>I am able to see real time streaming video on the screen.
>  >>
>  >>     Now I am planning to support two AV HDDs at the same time. So I 
> decided
>  >>to go for "raw1394_iso_multichannel_recv_init". From the
>  >>API documentation, I cannot go for the DMA receive mode here. So the data
>  >>may be coming in the user application lately. Is their any specific 
> reason
>  >>by which we cannot use Mapped Memory here ?
>  >>   
>  >>
> As far as I know, DMA memory mapping is always used by raw1394. The
> difference between the modes is that one is 'DMA buffer fill' and the
> other is 'packet per (DMA) buffer'.
> 
> The OHCI spec says: "A context to be enabled for multiChanMode, shall
> also be enabled for bufferFill and isochHeader modes. If multiChanMode
> is enabled without bufferFill and isochHeader, the resulting behavior is
> undefined."
> 
> For more info see:
> http://download.intel.com/technology/1394/download/ohci_11.pdf
> Receive modes: page 151-...
> Multichannel receive: page 159-...
> 
>  >The multichannel receive mode isn't really useful for streaming, it's
>  >typically just used for async stream packets.  What I'd suggest is to
>  >just use two raw1394handle_t's and receive one stream to one handle
>  >and the other stream to the other handle.
>  > 
>  >
> It might be inefficient, but you could use multichannel mode to avoid
> running out of receive DMA contexts.
> 
> Pieter
> 
> 
> 
> 
> ------------------------------------------------------------------------
> 
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share your
> opinions on IT & business topics through brief surveys-and earn cash
> http://www.techsay.com/default.php?page=join.php&p=sourceforge&CID=DEVDEV
> 
> 
> ------------------------------------------------------------------------
> 
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--------------060104080100090804030103
Content-Type: text/x-csrc;
 name="multiget.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="multiget.c"

/*
  multiget.c - multi-channel ISO reception demo
  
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

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>
#include <assert.h>
#include <stdlib.h>
#include <string.h>
#include <getopt.h>

/* parameters */

static unsigned int card = 0;

/* NOTE: this 'packetsize' parameter does not have to match the
   packetsize of the sender. However, an incorrect value for this
   'packetsize' will cause ieee1394 to make poor buffering decisions,
   which may result in excessive overflows. */

static unsigned int packetsize = 50;

static unsigned int buf_packets = 5000;


static unsigned int count;

static enum raw1394_iso_disposition recv_packet(raw1394handle_t handle,
						unsigned char *data,
						unsigned int len,
						unsigned char channel,
						unsigned char tag,
						unsigned char sy,
						unsigned int cycle,
						unsigned int dropped)
{
	count++;
	
	if(dropped) {
		printf("Dropped packets!\n");
//		exit(-1);
	}
	
	printf("cycle %4u channel %2u - ", cycle, channel);
	puts(data);

	return RAW1394_ISO_OK;
}


static void parse_args(int argc, char **argv) {
	static const struct option options[] = {
		{"card", 1, 0, 'c'},
		{"packetsize", 1, 0, 'p'},
		{"buf_packets", 1, 0, 'b'},
		{ 0, 0, 0, 0 }
	};

	int c, index;

	while((c = getopt_long(argc, argv, "c:p:b:", options, &index)) != -1) {
		switch(c) {
		case 'c': card = atoi(optarg); break;
		case 'p': packetsize = atoi(optarg); break;
		case 'b': buf_packets =atoi(optarg); break;
		default: break;
		}
	}
}

int main(int argc, char **argv)
{
	raw1394handle_t handle;

	parse_args(argc, argv);

	if(buf_packets < 100 || buf_packets > 10000) {
		fprintf(stderr, "bad value for buf_packets (100-10000)\n");
		return -1;
	}

	printf("multiget: card %u packetsize %u buf_packets %u\n", card, packetsize, buf_packets);
	
	handle = raw1394_new_handle();
	if(!handle) {
		perror("raw1394_new_handle");
		return -1;
	}

	do {
		if(raw1394_get_port_info(handle, NULL, 0) < 0) {
			perror("raw1394_get_port_info");
			return 1;
		}
        raw1394_set_port(handle, card);
	} while (errno == ESTALE);

	if(errno) {
		perror("raw1394_set_port");
		return 1;
	}

	if(raw1394_iso_multichannel_recv_init(handle,
					      recv_packet,
					      buf_packets,
					      packetsize,
					      -1)) {
		perror("raw1394_iso_recv_init");
		return 1;
	}

	if(raw1394_iso_recv_start(handle, -1, 0xF, 0)) {
		perror("raw1394_iso_recv_start");
		return 1;
	}

	if(raw1394_iso_recv_set_channel_mask(handle, 0xFFFFFFFFFFFFFFFF))
	{
		perror("raw1394_iso_recv_set_channel_mask");
		return 1;
	}
	
	while(1) {
		static unsigned int last_count = 0;
		
		if(raw1394_loop_iterate(handle)) {
			perror("raw1394_loop_iterate");
			return 1;
		}
		
		printf("multiget: received %u packets\n", count - last_count);
		last_count = count;
	}
	return 0;
}

--------------060104080100090804030103
Content-Type: text/x-csrc;
 name="multisend.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="multisend.c"

/*
  multisend.c - multi-channel ISO transmission demo
  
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

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <string.h>
#include <stdlib.h>
#include <sys/poll.h>
#include <getopt.h>

/* parameters */
static unsigned int card = 0;
static unsigned int n_channels = 1;
static unsigned int packetsize = 50;

/* one handle per channel */
struct channel {
	raw1394handle_t handle;
	unsigned int count, last_count;
};

static struct channel channels[64];

static enum raw1394_iso_disposition xmit_packet(raw1394handle_t handle,
						unsigned char *buf,
						unsigned int *len,
						unsigned char *tag,
						unsigned char *sy,
						int cycle,
						unsigned int dropped)
{
	struct channel *ch = raw1394_get_userdata(handle);
	
	if(dropped) {
		fprintf(stderr, "dropped packets!\n");
		exit(-1);
	}
	fprintf(stderr, "packet...\n");
	
	ch->count++;

	*tag = 1;
	*sy = 0;
	
	//sprintf(buf, "ch%02u %04d\n", ch - channels, cycle);
	strcpy(buf, "0123456789");
	*len = packetsize;
	
	return RAW1394_ISO_OK;
}


static void parse_args(int argc, char **argv) {
	static const struct option options[] = {
		{"card", 1, 0, 'c'},
		{"channels", 1, 0, 'h'},
		{"packetsize", 1, 0, 'p'},
		{ 0, 0, 0, 0 }
	};

	int c, index;

	while((c = getopt_long(argc, argv, "c:h:p:", options, &index)) != -1) {
		switch(c) {
		case 'c': card = atoi(optarg); break;
		case 'h': n_channels = atoi(optarg); break;
		case 'p': packetsize = atoi(optarg); break;
		default: break;
		}
	}
}


int main(int argc, char **argv)
{
	int i;
	
	parse_args(argc, argv);

	if(packetsize > 4000) {
		fprintf(stderr, "packet size too large (>4000)\n");
		return -1;
	}

	if(n_channels > 63) {
		fprintf(stderr, "too many channels (>63)\n");
		return -1;
	}
	
	printf("multisend: card %u channels %u packetsize %u\n",
	       card, n_channels, packetsize);

	for(i = 0; i < n_channels; i++) {
		struct channel *ch = &channels[i];
		
		ch->handle = raw1394_new_handle();
		if(!ch->handle) {
			perror("raw1394_new_handle");
			return -1;
		}

		raw1394_set_userdata(ch->handle, ch);

		do {
			if(raw1394_get_port_info(ch->handle, NULL, 0) < 0) {
				perror("raw1394_get_port_info");
				return -1;
			}
			raw1394_set_port(ch->handle, card);
		} while (errno == ESTALE);

		if(errno) {
			perror("raw1394_set_port");
			return -1;
		}

		if(raw1394_iso_xmit_init(ch->handle,
					 xmit_packet,
					 500,
					 packetsize,
					 i,
					 RAW1394_ISO_SPEED_400,
					 -1)) {
			perror("raw1394_iso_xmit_init");
			return -1;
		}
	}

	/* do the xmit_start as a separate step from init */
	for(i = 0; i < n_channels; i++) {
		if(raw1394_iso_xmit_start(channels[i].handle, -1, -1)) {
			perror("raw1394_iso_xmit_start");
			return -1;
		}
	}
	
	/* main loop */
	while(1) {
		struct pollfd pfd[64];
		
		/* set up pollfds */
		for(i = 0; i < n_channels; i++) {
			pfd[i].fd = raw1394_get_fd(channels[i].handle);
			pfd[i].events = POLLIN;
			pfd[i].revents = 0;
		}

		if(poll(pfd, n_channels, -1) == -1) {
			perror("poll");
			return -1;
		}

		for(i = 0; i < n_channels; i++) {
			if(pfd[i].revents) {
				if(raw1394_loop_iterate(channels[i].handle)) {
					perror("raw1394_loop_iterate");
					return -1;
				}

				fprintf(stderr, "multisend: sent %u packets on channel %d\n",
				       channels[i].count - channels[i].last_count, i);
				channels[i].last_count = channels[i].count;
			}
		}
	}
	
	return 0;
}

--------------060104080100090804030103--



