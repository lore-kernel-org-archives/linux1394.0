Message-ID: <4794659E.6020408@joow.be>
Date: Mon, 21 Jan 2008 10:27:58 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: ISO transmit issues (old stack)
Content-Type: multipart/mixed; boundary="------------020702050300090404050909"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------020702050300090404050909
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

I've been experiencing some difficulties lately with the raw1394 stack. 
I probably have been seeing these for a long time, but they were masked 
by some other issues in my code (never used a lot of xmit buffers).

Attached is a small ISO xmit test application that will send out dummy 
packets. The problem I see is that once the packet size exceeds a 
certain (undetermined) threshold, the xmit DMA context freezes. This 
threshold lies around 512 bytes (sufficiently lower than one page).

It seems that the product of NbBuffers * MaxPacketSize is to blame, 
since for a specific configuration, there seems to be a maximum on this 
product (i.e. you can trade-off one for the other). However that could 
also have to do with the fact that more interrupts occur when using less 
(but larger) buffers.

Controllers affected:
*  O2 Micro, Inc. Firewire (IEEE 1394) (rev 02)
*  Texas Instruments XIO2200(A) IEEE-1394a-2000 Controller (PHY/Link) 
(rev 01)
* not affected:
*  NEC Corporation uPD72874 IEEE1394 OHCI 1.1 3-port PHY-Link Ctrlr (rev 01)

Kernels:
ubuntu 7.10 2.6.22-14-rt
ubuntu 7.10 2.6.22-14-generic

Test setup:
Dell D820 Core2Duo. Happens both in normal (dual core) operation as in 
single core (dual core disabled in bios) mode.


I've spent most of yesterday trying to figure out what is happening, and 
the main thing I found is that the moment it freezes corresponds to a 
point in time where the DMA context has to be woken up (writing the wake 
flag) due to the descriptor list not being extended on time. The affectd 
controllers also don't seem to clear the 'wake' flag in the context 
control register.

The reason for the low-buffer-fill (even with lots of buffers) seems to 
be that the queue wait condition isn't woken up on time.

I have a suspicion that we are dealing with some sort of race condition 
in the buffer management.

Is this reproducible for other people?

Greets,

Pieter

--------------020702050300090404050909
Content-Type: text/x-csrc;
 name="testxmitstall.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="testxmitstall.c"

/*
 * ISO xmit stall test
 * This test stalls on certain controllers from a packet size = 225 on
 *
 * Controllers affected:
 *  O2 Micro, Inc. Firewire (IEEE 1394) (rev 02)
 *  Texas Instruments XIO2200(A) IEEE-1394a-2000 Controller (PHY/Link) (rev 01)
 * not affected:
 *  NEC Corporation uPD72874 IEEE1394 OHCI 1.1 3-port PHY-Link Ctrlr (rev 01)
 *
 * gcc -g -O3 -Wall -D_REENTRANT -std=c99 -D_GNU_SOURCE -o testxmitstall testxmitstall.c -lm -lpthread -lraw1394
 *
 * based on howdysend.c (unknown source, maybe Maas Digital LLC)
 */
#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <stdint.h>
#include <stdlib.h>

uint32_t count = 0;

#define IEEE1394_CARD   0

#define PACKET_SIZE     512
#define BUFF_PACKETS    64

#define CHANNEL         4
#define SPEED           RAW1394_ISO_SPEED_400
#define IRQ_INTERVAL    -1
#define PREBUFFERS      -1
#define START_ON_CYCLE  -1

#define PRINT_INTERVAL 100
#define COUNTDOWN 10000

static enum raw1394_iso_disposition myISOSender(raw1394handle_t handle,
		unsigned char *data,
		uint32_t *len,
		unsigned char *tag,
		unsigned char *sy,
		int32_t cycle,
		uint32_t dropped)
{
	//printf("In handler\n");
	//sprintf((char *)data, "Hello World %8u\n", count);
    count++;
	*len = PACKET_SIZE;
	*tag = 1;
	*sy = 0;
	if(dropped) printf("Dropped packets!\n");
	if (count % PRINT_INTERVAL == 0) printf("cycle=%d count=%d\n", cycle, count); 
	return 0;
}

void prepareXmit(raw1394handle_t handle)
{
	if(raw1394_iso_xmit_init(handle,
				myISOSender,
				BUFF_PACKETS,
				PACKET_SIZE,
				CHANNEL,
				SPEED,
				IRQ_INTERVAL))
	{
		perror("raw1394_iso_xmit_init");
		exit(1);
	}

	if(raw1394_iso_xmit_start(handle, START_ON_CYCLE, PREBUFFERS))
	{
		perror("raw1394_iso_xmit_start");
		exit(1);
	}
}

int32_t myResetHandler(raw1394handle_t handle, uint32_t generation)
{	
	printf("Reset happened\n");	
	raw1394_iso_shutdown(handle);
	raw1394_update_generation(handle, generation);
	prepareXmit(handle);
	return 0;
}

int32_t main(int32_t argc, char **argv)
{
	raw1394handle_t handle;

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
        raw1394_set_port(handle, IEEE1394_CARD );
	} while (errno == ESTALE);

	if(errno)
	{
		perror("raw1394_set_port");
		return 1;
	}


	prepareXmit(handle);

	if(raw1394_busreset_notify(handle, RAW1394_NOTIFY_ON))
	{
		perror("raw1394_busreset_notify");
		exit(1);
	}
	raw1394_set_bus_reset_handler(handle, myResetHandler);
	
    int count=COUNTDOWN;
	while(count--)
	{
		if(raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	return 0;
}

--------------020702050300090404050909--



