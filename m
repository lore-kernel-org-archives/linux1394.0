Message-ID: <3E23B157.4080301@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: And now with the correct legal info (Was: updated versions of satsend/satget)
References: <3E2338ED.4070603@keyww.com>
Content-Type: multipart/mixed;
 boundary="------------030207010405040401030608"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 13 22:44:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------030207010405040401030608
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Griggs, Travis wrote:
> Here are updated versions of the satsend/satget programs which send/get
> verified ramping patterns on arbitrary channels, arbitrary packet sizes,
> arbitrary speeds, and arbitrary cards. Enjoy.
> 
> Somewhat aligned to that is a question, that is not particular to 1394
> itself, but is germain. These programs I hacked by basically taking a
> similiar programs multisend/multiget provided by Dan Maas and warping
> them to do this. Dan has (I think) the GPL thing at the top, am I
> supposed to put that at the top of the programs I wrote? I had deleted
> it because I got tired of paging past it every time I edited the code. :)

Here are newer versions with better GPL/legalese compliance; thanks Dan 
for the tips.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------030207010405040401030608
Content-Type: text/x-chdr;
 name="sat.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="sat.h"

#define STAT_INCREMENT 5000000
#define deltaT(start, stop) \
	(((stop.tv_sec - start.tv_sec) * 1000000) +\
     (stop.tv_usec - start.tv_usec))

--------------030207010405040401030608
Content-Type: text/x-csrc;
 name="satget.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="satget.c"

// satget.c - (c) Travis Griggs 2003
// based on code (c) Maas Digital 2002
// GPL license version 2 or later

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>
#include <assert.h>
#include <stdlib.h>
#include <string.h>
#include <getopt.h>
#include "sat.h"

/* parameters */

static unsigned int card = 0;
static unsigned int n_channels = 4;
unsigned int packetSize = 50;

struct timeval stopTime, startTime;

unsigned int bytesRcvd = 0;
unsigned char counters[64];

static enum raw1394_iso_disposition getHandler(raw1394handle_t handle,
						unsigned char *data,
						unsigned int len,
						unsigned char channel,
						unsigned char tag,
						unsigned char sy,
						unsigned int cycle,
						unsigned int dropped)
{
	if(counters[channel] != data[0])
	{
		fprintf(stderr, "counter data start mismatch! counters[%u]= %u data[%u] = %u\n",
				channel, counters[channel], 0, data[0]);
	}
	counters[channel] = data[0] + 1;
	if(counters[channel] != data[len-1])
	{
		fprintf(stderr, "counter data end mismatch! counters[%u]= %u data[%u] = %u\n",
				channel, counters[channel], len - 1, data[len-1]);
	}
	counters[channel] = data[len-1] + 1;

	if(dropped) fprintf(stderr, "Dropped packets!\n");

	bytesRcvd += len;
	if(bytesRcvd > STAT_INCREMENT)
	{
		unsigned int diff;
		gettimeofday(&stopTime, NULL);
		diff = deltaT(startTime, stopTime);
		printf("%f MB/sec recv\n", ((float)bytesRcvd / (float)diff));
		bytesRcvd = 0;
		gettimeofday(&startTime, NULL);
	}

	return RAW1394_ISO_OK;
}


static void parse_args(int argc, char **argv) {
	static const struct option options[] = {
		{"card", 1, 0, 'c'},
		{"channels", 1, 0, 'n'},
		{"packet", 1, 0, 'p'},
		{ 0, 0, 0, 0 }
	};

	int c, index;

	while((c = getopt_long(argc, argv, "c:n:", options, &index)) != -1) {
		switch(c) {
		case 'c': card = atoi(optarg); break;
		case 'n': n_channels = atoi(optarg); break;
		case 'p': packetSize = atoi(optarg); break;
		default: break;
		}
	}
}

int main(int argc, char **argv)
{
	raw1394handle_t handle;

	parse_args(argc, argv);

	if(n_channels > 63) {
		fprintf(stderr, "too many channels (>63)\n");
		return -1;
	}

	printf("satget: card %u channels %u packetsize %u\n",
	       card, n_channels, packetSize);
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
					      getHandler,
					      1024,
					      packetSize,
					      -1)) {
		perror("raw1394_iso_recv_init");
		return 1;
	}

	if(raw1394_iso_recv_start(handle, -1)) {
		perror("raw1394_iso_recv_start");
		return 1;
	}

	if(raw1394_iso_recv_set_channel_mask(handle, (1 << n_channels) - 1))
	{
		perror("raw1394_iso_recv_set_channel_mask");
		return 1;
	}
	
	memset(counters, 0, sizeof(counters));
	gettimeofday(&startTime, NULL);
	while(1) {
		if(raw1394_loop_iterate(handle)) {
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	return 0;
}

--------------030207010405040401030608
Content-Type: text/x-csrc;
 name="satsend.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="satsend.c"

// satsend.c - (c) Travis Griggs 2003
// based on code (c) Maas Digital 2002
// GPL license version 2 or later

#include <libraw1394/raw1394.h>
#include <unistd.h>
#include <stdio.h>
#include <errno.h>
#include <string.h>
#include <stdlib.h>
#include <sys/poll.h>
#include <getopt.h>
#include "sat.h"

/* parameters */
static unsigned int card = 0;
static unsigned int n_channels = 4;
static unsigned int speed = 100;
unsigned int bytesXmted = 0;
unsigned int packetSize = 50;
struct timeval startTime, stopTime;

/* one handle per channel */
typedef struct {
	raw1394handle_t handle;
	unsigned char counter;
} Channel, *pChannel;

static Channel channels[64];

static enum raw1394_iso_disposition sendHandler(raw1394handle_t handle,
						unsigned char *data,
						unsigned int *len,
						unsigned char *tag,
						unsigned char *sy,
						int cycle,
						unsigned int dropped)
{
	pChannel ch = raw1394_get_userdata(handle);
	*len = packetSize;
	data[0] = ch->counter++;
	data[packetSize - 1] = ch->counter++;
	*tag = 1;
	*sy = 0;

	if(dropped) fprintf(stderr, "Dropped packets!\n");

	bytesXmted += packetSize;
	if(bytesXmted > STAT_INCREMENT)
	{
		unsigned int diff;
		gettimeofday(&stopTime, NULL);
		diff = deltaT(startTime, stopTime);
		printf("%f MB/sec xmit\n", (float)(bytesXmted) / (float)diff);
		bytesXmted = 0;
		gettimeofday(&startTime, NULL);
	}

	return RAW1394_ISO_OK;
}

static void parse_args(int argc, char **argv) {
	static const struct option options[] = {
		{"card", 1, 0, 'c'},
		{"channels", 1, 0, 'n'},
		{"speed", 1, 0, 's'},
		{"packet", 1, 0, 'p'},
		{ 0, 0, 0, 0 }
	};

	int c, index;

	while((c = getopt_long(argc, argv, "p:c:n:s:", options, &index)) != -1) {
		switch(c) {
		case 'c': card = atoi(optarg); break;
		case 'n': n_channels = atoi(optarg); break;
		case 's': speed = atoi(optarg); break;
		case 'p': packetSize = atoi(optarg); break;
		default: break;
		}
	}
}


int main(int argc, char **argv)
{
	int i;
	enum raw1394_iso_speed isoSpeed;
	
	parse_args(argc, argv);

	if(n_channels > 63) {
		fprintf(stderr, "too many channels (>63)\n");
		return -1;
	}

	if(speed != 100 && speed != 200 && speed != 400) {
		fprintf(stderr, "incorrect speed (!= 100, 200, 400)\n");
		return -1;
	}

	switch(speed) {
		case 100: isoSpeed = RAW1394_ISO_SPEED_100; break;
		case 200: isoSpeed = RAW1394_ISO_SPEED_200; break;
		case 400: isoSpeed = RAW1394_ISO_SPEED_400; break;
	}

	printf("satsend: card %u channels %u packetsize %u speed %u\n",
	       card, n_channels, packetSize, speed);

	for(i = 0; i < n_channels; i++) {
		pChannel ch = &channels[i];
		ch->counter = 0;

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
					 sendHandler,
					 2048,
					 packetSize,
					 i,
					 isoSpeed,
					 -1)) {
			perror("raw1394_iso_xmit_init");
			return -1;
		}
	}

	/* do the xmit_start as a separate step from init */
	for(i = 0; i < n_channels; i++) {
		if(raw1394_iso_xmit_start(channels[i].handle, -1, 0)) {
			perror("raw1394_iso_xmit_start");
			return -1;
		}
	}

	/* main loop */
	gettimeofday(&startTime, NULL);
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
//				printf("about to poll\n");
				if(raw1394_loop_iterate(channels[i].handle)) {
					perror("raw1394_loop_iterate");
					return -1;
				}
			}
		}
	}
	
	return 0;
}

--------------030207010405040401030608--




