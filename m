Message-ID: <3DC2E829.1070601@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Further ISO testing problems -- multiple channels
Content-Type: multipart/mixed;
 boundary="------------000307030105070600080105"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  1 12:57:23 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------000307030105070600080105
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

In anticipation of hopefully being able to resolve the problems with my 
simple 1 channel pc-2-pc, I have a multi channel version. Following the 
advice of others, I'm just creating 4 handles and doing them parallel 
like. This one doesn't have any debug "I'm here" code in it. Because it 
seems to die right away. The whole goal with this is to saturate the bus 
with as much data as possible, basically test real throughput when using 
4 channels. Here's what I get when running satget:

travis@aedv-tgriggs8:~/firewire/tests$ satget
raw1394_iso_recv_init: Cannot allocate memory

The weird thing is, I dropped the max-packet down to like 200, and the 
num-packets all the way to 1! But it still tells me it can't allocate. 
As soon as I go to 3 channels though, everythings just fine. Any ideas.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------000307030105070600080105
Content-Type: text/x-chdr;
 name="sat.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="sat.h"

#define NUM_CHANNELS 4
#define PAYLOAD_SIZE (2048 / NUM_CHANNELS)
#define RING_SIZE 256
#define STAT_INCREMENT 2000000

--------------000307030105070600080105
Content-Type: text/x-csrc;
 name="satget.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="satget.c"

#include <stdio.h>
#include <errno.h>
#include <sys/poll.h>
#include <unistd.h>
#include <sys/time.h>
#include <libraw1394/raw1394.h>

#include "sat.h"

unsigned int bytesRcvd;
struct timeval startTime, stopTime;

int isoLineHandler(raw1394handle_t handle,
		unsigned char *data,
		unsigned int len,
		unsigned char channel,
		unsigned char tag,
		unsigned char sy,
		unsigned int cycle,
		unsigned int dropped)
{
	bytesRcvd += len;
	if(bytesRcvd > STAT_INCREMENT)
	{
		unsigned int diff;
		gettimeofday(&stopTime, NULL);
		diff =
			((stopTime.tv_sec - startTime.tv_sec) * 1000000) +
			(stopTime.tv_usec - startTime.tv_usec);
		printf("%f bytes/second received\n",
				((float)(bytesRcvd * 1000000) / (float)diff));
		bytesRcvd = 0;
		gettimeofday(&startTime, NULL);
	}
}

int main(int argc, char **argv)
{
	raw1394handle_t handles[NUM_CHANNELS];
	int i;

	for(i = 0; i < NUM_CHANNELS; i++)
	{
		if(!(handles[i] = raw1394_new_handle()))
		{
			perror("raw1394_new_handle");
			return -1;
		}

		do
		{
			if (raw1394_get_port_info(handles[i], NULL, 0) < 0)
			{
				perror("raw1394_get_port_info");
				return 1;
	        }
	        raw1394_set_port(handles[i], 0);
		} while (errno == ESTALE);
	
		if(errno)
		{
			perror("raw1394_set_port");
			return 1;
		}
	}

	for(i = 0; i < NUM_CHANNELS; i++)
	{
		if(raw1394_iso_recv_init(handles[i],
					isoLineHandler,
					RING_SIZE,
					PAYLOAD_SIZE,
					i,
					-1))
		{
			perror("raw1394_iso_recv_init");
			return 1;
		}
		if(raw1394_iso_recv_start(handles[i], -1))
		{
			perror("raw1394_iso_recv_start");
			return 1;
		}
	}

	gettimeofday(&startTime, NULL);
	bytesRcvd = 0;
	while(1)
	{
		for(i = 0; i < NUM_CHANNELS; i++) raw1394_loop_iterate(handles[i]);
	}
	exit(0);
}

--------------000307030105070600080105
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

int sendHandler(raw1394handle_t handle,
		unsigned char *data,
		unsigned int *len,
		unsigned char *tag,
		unsigned char *sy,
		unsigned int cycle,
		unsigned int dropped)
{
	unsigned int *xmit;
	bytesXmted += PAYLOAD_SIZE;
	if(bytesXmted > STAT_INCREMENT)
	{
		unsigned int diff;
		gettimeofday(&stopTime, NULL);
		diff = ((stopTime.tv_sec - startTime.tv_sec) * 1000000) +
 		      (stopTime.tv_usec - startTime.tv_usec);
		printf("%f bytes/second transmitted\n", (float)(bytesXmted * 1000000) / (float)diff);
		bytesXmted = 0;
		gettimeofday(&startTime, NULL);
	}
	*len = PAYLOAD_SIZE;
	*tag = 1;
	*sy = 0;
	if(dropped) printf("Dropped packets!\n");
	return RAW1394_ISO_OK;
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
	while(1)
	{
		for(currentChannel = 0; currentChannel < NUM_CHANNELS; currentChannel++)
			raw1394_loop_iterate(handles[currentChannel]);
	}
	exit(0);
}


--------------000307030105070600080105--




