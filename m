Message-ID: <3DDE37EA.1080107@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: ISO behavior goes downhill :(
References: <3DDE845F.1040906@keyww.com> <20021122151733.A3985@morpheus>
Content-Type: multipart/mixed;
 boundary="------------020904020008030904030208"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 22 15:40:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------020904020008030904030208
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Maas wrote:
> Hi Travis, thanks for testing.

My pleasure, I may be way on the greenie side of all this stuff, but I 
can keep hammering away at the test cases. :)

> Yes, the branches are gone now. Everything is in trunk.

Cool. Still haven't figured out a good way to compute "what have I 
changed since i checked this out" yet.

> 
> I think I see the problem with your program. You are alternately
> calling raw1394_loop_iterate() on one handle and then the next. This
> won't work, because raw1394_loop_iterate() waits for an event to
> happen before returning. If an event happens on a handle that is not
> being waited for, you'll miss it.

Fair enough.

> 
> Just to be sure, run 'strace satsend'. If my theory is correct, it
> will hang up in a call to read(). (also, as always check your kernel
> log - /var/log/messages or whatever your distro uses - rawiso will
> always write something there if a serious error happens)

Yup. strace (learned a new tool today, thanks!) shows it sticks hard in 
read.

> 
> The solution is to use poll() (or select) to multiplex the two
> handles. Your main loop needs to look something like this (untested
> code):
> 
> while(1) {
>         struct pollfd pfd[NUM_CHANNELS];
> 
>         for(int i = 0; i < NUM_CHANNELS; i++) {
>                 pfd[i].fd = raw1394_get_fd(handles[i]);
>                 pfd[i].events = POLLIN;
>                 pfd[i].revents = 0;
>         }
> 
>         if((poll(&pfd[0], NUM_CHANNELS, -1) == -1) && (errno != EINTR)) {
>                 // error
>         }
> 
>         for(int i = 0; i < NUM_CHANNELS; i++) {
>                 if(pfd[i].revents & POLLIN) {
>                         raw1394_loop_iterate(handles[i]);
>                 }
>         }
> }

However, this didn't seem to fix it. Fixed files (which match the above 
very closely), don't seem to change the behavior much. Now, strace shows 
it hanging up in poll after cycling anywhere between couple ~50MB worth 
of date. What's especially weird, is that's the case even if I set 
NUM_CHANNELS to 1, it behaves the same.

OT Question: Can one reuse pollfd structs/fd_sets? IOW, can the 
initialization of them be hoisted up out of the while(1) loop?

As for excessive debugging output, the only thing I'm seeing in 
/var/log/kern.log while running these tests is:
Nov 22 05:12:10 Emperor kernel: ohci1394_0: IntEvent: 00000040
Nov 22 05:12:11 Emperor last message repeated 54 times
Nov 22 05:16:11 Emperor kernel: ohci1394_0: IntEvent: 00000040
Nov 22 05:17:31 Emperor last message repeated 1262 times
Nov 22 05:18:26 Emperor last message repeated 51 times
Nov 22 05:19:31 Emperor last message repeated 268 times
Nov 22 05:20:11 Emperor last message repeated 68 times
Nov 22 05:21:56 Emperor kernel: ohci1394_0: IntEvent: 00000040
Nov 22 05:22:16 Emperor last message repeated 351 times
Nov 22 05:45:33 Emperor kernel: ohci1394_0: IntEvent: 00000040
Nov 22 05:46:10 Emperor last message repeated 275 times

Pretty repetitive :)

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------020904020008030904030208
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
	int i;
	raw1394handle_t handles[NUM_CHANNELS];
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
		if(raw1394_iso_xmit_init(handles[i],
					sendHandler,
					RING_SIZE,
					PAYLOAD_SIZE,
					i,
					RAW1394_ISO_SPEED_400,
					-1))
		{
			perror("raw1394_iso_xmit_init");
			return 1;
		}
		if(raw1394_iso_xmit_start(handles[i], -1, 0))
		{
			perror("raw1394_iso_xmit_start");
			return 1;
		}
	}

	gettimeofday(&startTime, NULL);
	bytesXmted = 0;
	for(i = 0; i < NUM_CHANNELS; i++)
		counters[i] = 0;
	while(1)
	{
		struct pollfd pfds[NUM_CHANNELS];
		for(i = 0; i < NUM_CHANNELS; i++)
		{
			pfds[i].fd = raw1394_get_fd(handles[i]);
			pfds[i].events = POLLIN;
			pfds[i].revents = 0;
		}
		
		poll(pfds, NUM_CHANNELS, -1);

		for(i = 0; i < NUM_CHANNELS; i++)
		{
//printf("loop iterate\n");
			currentChannel = i;
			if(pfds[i].revents & POLLIN)
			{
				raw1394_loop_iterate(handles[i]);
			}
		}
	}
	exit(0);
}


--------------020904020008030904030208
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

--------------020904020008030904030208--




