Message-ID: <3DDE845F.1040906@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: ISO behavior goes downhill :(
Content-Type: multipart/mixed;
 boundary="------------070500010702020505090501"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 22 11:25:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------070500010702020505090501
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Endowed with a separate Linux devel box which makes me much less nervous 
about DMA controllers running amuck on my memory... I've reentered the 
fray again. I've gotten the latest trunk versions of both libraw and 
ieee1394 just this morning and rebuilt everything (I'm assuming here 
that all of the rawiso branches have been moved to the trunks, I thought 
I saw emails to that effect).

So I'm back at it with this simple satsend program. This program 
attempts to use N channels (defined in sat.h) to then saturate the ISO 
bus's bandwidth. It writes a very minimal validation token which an 
accompanying satget can validate. At this point though, I'm just trying 
to get satsend to work, it shouldn't matter whether I'm running any sort 
of reception program or not, right (in fact I don't think I even have to 
have my firewire card connected to anything)? So when I run it, it runs 
for a little bit and then just stops. Sometimes, it gets maybe 4 16MB 
chunks sent and statted, sometimes 2, sometimes none. Any ideas from anyone?

program attached, compile with:

gcc -o satsend satsend.c -lraw1394

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------070500010702020505090501
Content-Type: text/x-chdr;
 name="sat.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="sat.h"

#define NUM_CHANNELS 1
#define PAYLOAD_SIZE (2048 / NUM_CHANNELS)
#define RING_SIZE 256
#define STAT_INCREMENT 16000000
#define deltaT(start, stop) \
	(((stop.tv_sec - start.tv_sec) * 1000000) +\
     (stop.tv_usec - start.tv_usec))

--------------070500010702020505090501
Content-Type: text/x-csrc;
 name="satsend.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="satsend.c"

#include <stdio.h>
#include <errno.h>
#include <sys/poll.h>
#include <unistd.h>
#include <fcntl.h>
#include <libraw1394/raw1394.h>
#include "sat.h"

struct timeval startTime, stopTime;
unsigned bytesXmted;
unsigned int currentChannel;
unsigned char counters[NUM_CHANNELS];

int sendHandler(raw1394handle_t handle,
		unsigned char *data,
		unsigned int *len,
		unsigned char *tag,
		unsigned char *sy,
		unsigned int cycle,
		unsigned int dropped)
{
	bytesXmted += PAYLOAD_SIZE;
//printf("%d\n", bytesXmted);
	if(bytesXmted > STAT_INCREMENT)
	{
		unsigned int diff;
		gettimeofday(&stopTime, NULL);
		diff = deltaT(startTime, stopTime);
		printf("%f MB/sec xmit\n", (float)(bytesXmted) / (float)diff);
		bytesXmted = 0;
		gettimeofday(&startTime, NULL);
	}
	*len = PAYLOAD_SIZE;
	data[0] = currentChannel;
	data[PAYLOAD_SIZE -1] = counters[currentChannel]++;
	*tag = 1;
	*sy = 0;
	if(dropped) printf("Dropped packets!\n");
	return 0;
}

int main(int argc, char **argv)
{
	raw1394handle_t handles[NUM_CHANNELS];
	for(currentChannel = 0; currentChannel < NUM_CHANNELS; currentChannel++)
	{
		if(!(handles[currentChannel] = raw1394_new_handle()))
		{
			perror("raw1394_new_handle");
			return -1;
		}

		do
		{
			if (raw1394_get_port_info(handles[currentChannel], NULL, 0) < 0)
			{
				perror("raw1394_get_port_info");
				return 1;
	        }
	        raw1394_set_port(handles[currentChannel], 0);
		} while (errno == ESTALE);
	
		if(errno)
		{
			perror("raw1394_set_port");
			return 1;
		}
	}

	for(currentChannel = 0; currentChannel < NUM_CHANNELS; currentChannel++)
	{
		if(raw1394_iso_xmit_init(handles[currentChannel],
					sendHandler,
					RING_SIZE,
					PAYLOAD_SIZE,
					currentChannel,
					RAW1394_ISO_SPEED_400,
					-1))
		{
			perror("raw1394_iso_xmit_init");
			return 1;
		}
		if(raw1394_iso_xmit_start(handles[currentChannel], -1, 0))
		{
			perror("raw1394_iso_xmit_start");
			return 1;
		}
	}

	gettimeofday(&startTime, NULL);
	bytesXmted = 0;
	for(currentChannel = 0; currentChannel < NUM_CHANNELS; currentChannel++)
		counters[currentChannel] = 0;
	while(1)
	{
		for(currentChannel = 0; currentChannel < NUM_CHANNELS; currentChannel++)
		{
//printf("loop iterate\n");
			raw1394_loop_iterate(handles[currentChannel]);
		}
	}
	exit(0);
}


--------------070500010702020505090501--




