Message-ID: <4250FCDE.8040607@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] firmware version
References: <424D4F42.3000701@joow.be> <200504020043.35461.wagi@monom.org> <424E5F49.50908@joow.be> <20050404031822.GE1111@conscoop.ottawa.on.ca> <4250F87D.9060800@joow.be>
In-Reply-To: <4250F87D.9060800@joow.be>
Content-Type: multipart/mixed;
 boundary="------------040902040606050209060703"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  4 01:37:52 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Jody McIntyre <scjody@modernduck.com>, freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------040902040606050209060703
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

now with the test program attached

Pieter Palmers wrote:

> One way or another, the freebob backend stops working when upgrading 
> ieee1394 to a version higher than SVN1270.
> I didn't do any bug-spotting, I just tracked the maximum svn I could use.
>
> The svn log for 1271 shows that there have been some changes regarding 
> DMA on ohci1394.c, so I assume it has something to do with that. This 
> also seems a rather large update, so maybe there is still something 
> wrong with it.
>
> But I can't give you any details for the moment. I'll try and see if I 
> can pin down this problem somewhat more specific, but that might take 
> a while. If I remeber correctly it system stopped receiving the ISO 
> stream. Other stuff still works (FCP, async, ...). I also noticed that 
> the interrupt counter (/proc/interrupts) for ohci1394 doesn't increase 
> when receiving an ISO stream with rev 1273. With older versions it 
> does, as I would expect. It might be a higher level problem too, I 
> don't know how I can figure out if it is.
>
> I use kernel 2.6.11.6 on an AMD AthlonXP / nForce2 with the built in 
> nForce2 FW port. This week I might be able to test it on some other HW 
> (laptop and other FW card)
>
> Pieter
>
> PS: I attached a test program that I use to see if basic ISO operation 
> works. The libiec61883 CMP procedures are meant to make the attached 
> device send out an ISO stream.
>
> PPS: some version combinations I tested:
>
> using: ieee1394 svn rev 1241, raw1394 svn rev 152, iec61883 svn rev 50 
> : OK, test program uses old CMP (situation before the update)
> using: ieee1394 svn rev 1241, raw1394 svn rev 154, iec61883 svn rev 51 
> : OK, test program uses old CMP
> using: ieee1394 svn rev 1241, raw1394 svn rev 154, iec61883 svn rev 52 
> : OK, test program uses new CMP
> using: ieee1394 svn rev 1241, raw1394 svn rev 154, iec61883 svn rev 53 
> : OK, test program uses new CMP
> using: ieee1394 svn rev 1273, raw1394 svn rev 152, iec61883 svn rev 50 
> : not ok
> using: ieee1394 svn rev 1273, raw1394 svn rev 154, iec61883 svn rev 53 
> : not ok
> using: ieee1394 svn rev 1270, raw1394 svn rev 152, iec61883 svn rev 50 
> : OK, test program uses old CMP
> using: ieee1394 svn rev 1270, raw1394 svn rev 154, iec61883 svn rev 53 
> : OK, test program uses new CMP
>
>
> Jody McIntyre wrote:
>
>> On Sat, Apr 02, 2005 at 11:00:57AM +0200, Pieter Palmers wrote:
>>  
>>
>>> [...]
>>>
>>> PS: don't upgrade to ieee1394 SNV > 1270, it is broken
>>>   
>>
>>
>> In what way?  Does 1270 work for you?  1273 will be in kernel 2.6.12
>> unless I do something about it soon, so I'm a bit concerned by your
>> statement.
>>
>> Jody
>>
>>  
>>
>
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> Freebob-devel mailing list
> Freebob-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/freebob-devel
>


--------------040902040606050209060703
Content-Type: text/x-csrc;
 name="test-freebob-iso.c"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline;
 filename="test-freebob-iso.c"

/* 
 * FreeBob Test Program
 * Copyright (C) 2005 Pieter Palmers
 *
 * Timing code shamelessly copied from Mixxx source code
 *   (C) 2002 by Tue and Ken Haste Andersen
 */

/* Based upon code from: 
 * libiec61883 - Linux IEEE 1394 streaming media library.
 * Copyright (C) 2004 Kristian Hogsberg and Dan Dennedy
 *
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with this library; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
 */

/*
 * ./test-freebob-iso -b 100 -i 10 -p 1024
 */

  
#include <libiec61883/iec61883.h>
#include <stdio.h>
#include <sys/select.h>
#include <signal.h>
#include <string.h>
#include <stdlib.h>
#include <sys/time.h>
#include <errno.h>
#include <time.h>
	
	#define QUATAFIRE_DEFAULT_SAMPLE_RATE 48000
	#define QUATAFIRE_OUT_DIMENSION 11
	#define QUATAFIRE_IN_DIMENSION 7
	#define QUATAFIRE_INPUT_TARGET_CHANNEL 1
	#define QUATAFIRE_MIDI_OUT_STREAM_POSITION 10 

inline unsigned long currentTime2() {
	struct timeval now;
	gettimeofday(&now, NULL);
	return now.tv_sec*1000+now.tv_usec/1000;
}

static int g_done = 0;

static void sighandler (int sig)
{
	g_done = 1;
}

static enum raw1394_iso_disposition 
iso_handler(raw1394handle_t handle, unsigned char *data, 
        unsigned int length, unsigned char channel,
        unsigned char tag, unsigned char sy, unsigned int cycle, 
        unsigned int dropped)
{
        int ret;
        static unsigned int counter = 0;

        if (++counter % 1000 == 0)
                 fprintf(stderr, "\r    %uK packets", counter/1000);

        /* write header */
 /*       write(file, &length, sizeof(length));
        write(file, &channel, sizeof(channel));
        write(file, &tag, sizeof(tag));
        write(file, &sy, sizeof(sy));
        sy = 0;
        write(file, &sy, sizeof(sy));

        while (length) {
                ret = write(file, data, length);
                if (ret < 0) {
                        perror("data write");
                        return RAW1394_ISO_ERROR;
                }

                length -= ret;
                data += ret;
        }
*/
        return RAW1394_ISO_OK;
}

//enum raw1394_iso_dma_recv_mode mode = RAW1394_DMA_DEFAULT;
enum raw1394_iso_dma_recv_mode mode = RAW1394_DMA_BUFFERFILL;
//enum raw1394_iso_dma_recv_mode mode = RAW1394_DMA_PACKET_PER_BUFFER;
//#define BUFFER 1000
//#define IRQ 20
//#define PACKET_MAX 8192

int main (int argc, char *argv[])
{
	raw1394handle_t handle = raw1394_new_handle_on_port (0);
	nodeid_t node = 0xffc0;
	FILE *f = NULL;
	int is_transmit = 0;
	int node_specified = 0;
	int i;
	int channel;
	int bandwidth = -1;
	int heartbeat=0;
	int iplug=-1;
	int oplug=-1;	
	int irq=100;
	int BUFFER=1000;
	int PACKET_MAX=1024;

	u_int64_t listen_channels=0xFFFFFFFF;
	unsigned long which_port;

	signal (SIGINT, sighandler);
	signal (SIGPIPE, sighandler);
	
	for (i = 1; i < argc; i++) {
		
		if (strncmp (argv[i], "-h", 2) == 0 || 
			strncmp (argv[i], "--h", 3) == 0)
		{
			fprintf (stderr, 
			"usage: %s [[-r | -t] node-id]", argv[0]);
			raw1394_destroy_handle (handle);
			return 1;
		} else if (strncmp (argv[i], "-t", 2) == 0) {
			node |= atoi (argv[++i]);
			is_transmit = 1;
			node_specified = 1;
		} else if (strncmp (argv[i], "-r", 2) == 0) {
			node |= atoi (argv[++i]);
			is_transmit = 0;
			node_specified = 1;
		} else if (strncmp (argv[i], "-b", 2) == 0) {
			BUFFER = atoi (argv[++i]);
		} else if (strncmp (argv[i], "-p", 2) == 0) {
			PACKET_MAX = atoi (argv[++i]);
		} else if (strncmp (argv[i], "-i", 2) == 0) {
			irq = atoi (argv[++i]);
		} else if (!node_specified) {
			is_transmit = 1;
		}
	}
		
	if (handle) {
		fprintf (stderr, "Init ISO receive handler...\n");

		if (mode == RAW1394_DMA_DEFAULT) {
			fprintf (stderr, "   RAW1394_DMA_DEFAULT (BUFFER=%d,PACKET_MAX=%d,IRQ=%d)...\n",BUFFER,PACKET_MAX, irq);
			
			raw1394_iso_multichannel_recv_init(handle, iso_handler,
				BUFFER, PACKET_MAX, irq); /* >2048 makes rawiso stall! */
			raw1394_iso_recv_set_channel_mask(handle, listen_channels);
	
		} else {
			fprintf (stderr, "   other mode (BUFFER=%d,PACKET_MAX=%d,IRQ=%d)...\n",BUFFER,PACKET_MAX, irq);
			for (i = 0; i < 64; i++) {
				if (!(listen_channels & 1ULL << i))
					continue;
				raw1394_iso_recv_init(handle, iso_handler, BUFFER, PACKET_MAX,
					i, mode, irq);
			}
		}

		fprintf (stderr, "Start ISO receive...\n");
		raw1394_iso_recv_start(handle, -1, -1, 0);

		fprintf (stderr, "Create CMP connection...\n");
		channel = iec61883_cmp_connect (handle, raw1394_get_local_id (handle),  &oplug, node, &iplug, &bandwidth);
		if (channel > -1) {
			//amdtp_receive (handle, f, channel);
		} else {
			fprintf (stderr, "Connect failed, reverting to broadcast channel 63.\n");
		}
	
		fprintf (stderr, "Running raw1394_loop_iterate()...\n");

		while ((raw1394_loop_iterate(handle) == 0) && !g_done) {
			if(heartbeat) {
				fprintf (stderr, "\r°");
				heartbeat=0;
			} else {
				fprintf (stderr, "\r*");
				heartbeat=1;
			}

		}

		fprintf (stderr, "Closing CMP connection...\n");
		iec61883_cmp_disconnect (handle, raw1394_get_local_id (handle), oplug, node, iplug, channel, bandwidth);

		fprintf (stderr, "Shutdown...\n");
	
		fprintf(stderr, "\n");
		raw1394_iso_shutdown(handle);
		raw1394_destroy_handle(handle);
	} else {
		fprintf (stderr, "Failed to get libraw1394 handle\n %d: %s\n",errno,strerror(errno));
		return -1;
	}
	
	return 0;
}

--------------040902040606050209060703--



