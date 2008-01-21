Message-ID: <4795234B.4030506@joow.be>
Date: Mon, 21 Jan 2008 23:57:15 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: ISO transmit issues (old stack) (cont)
References: <4794659E.6020408@joow.be>
In-Reply-To: <4794659E.6020408@joow.be>
Content-Type: multipart/mixed; boundary="------------050605030100080903060003"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------050605030100080903060003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

I've been hammering on this for a while now, and finally I seem to have 
made some progress...

attached is a patch that sets the skip address for the OHCI descriptor 
block to the block address itself, hence causing a packet to be delayed 
whenever a problem occurs. This solves the hang for me, but will 
sporadically generate a non-monotonic cycle iterate. The larger the 
buffer size, the more of these I get. I suspect that there is some sort 
of error happening in the controller that causes a skip. Since 
previously the skip address was zero, this could lead to a deadlock. The 
spec states that when the wait flag is set, the controller shall check 
the last address it used to branch. Hence if the DMA blocked on a skip 
descriptor (since they all were 0), it would stay that way even when 
flagged.

Another issue is that for normal packets (i.e. not end of the list) the 
skip descriptor can't be 0, at least that's how I read the spec.

Anyway, attached the patch for you guys to think about. This might 
influence other parts of the code but I'd like some feedback on this. 
don't have the time to dig any deeper into this ATM.

another attachment is the updated test application. This version (with 
it's default settings) will cause spurious nonmonotonic cycles on my 
O2Micro controller. For
#define PACKET_SIZE     1024
it generates a lot of these messages.

Greets,

Pieter

--------------050605030100080903060003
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
#define BUFF_PACKETS    2048

#define CHANNEL         4
#define SPEED           RAW1394_ISO_SPEED_400
#define IRQ_INTERVAL    -1
#define PREBUFFERS      0
#define START_ON_CYCLE  -1

#define PRINT_INTERVAL 100
#define COUNTDOWN 10000

int32_t last_cycle = -1;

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
	if (last_cycle >= 0) {
		if (cycle != (last_cycle + 1) % 8000) {
			printf("nonmonotonic cycles: this: %04d, last: %04d\n", cycle, last_cycle);
		}
	}
	last_cycle = cycle;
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
	
    int countdown=COUNTDOWN;
	while(countdown--)
	{
		if(raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	return 0;
}

--------------050605030100080903060003
Content-Type: text/x-patch;
 name="skipaddress.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="skipaddress.patch"

--- ieee1394-2.6.22-14-rt-std/ohci1394.c	2008-01-01 21:30:16.000000000 +0100
+++ ieee1394-2.6.22-14-rt-2/ohci1394.c	2008-01-21 23:19:47.000000000 +0100
@@ -2102,6 +2102,12 @@
 	prev->output_last.branchAddress = cpu_to_le32(
 		dma_prog_region_offset_to_bus(&xmit->prog, sizeof(struct iso_xmit_cmd) * next_i) | 3);
 
+	/* set skip address to the current descriptor block
+	   the controller will resend the current descriptor on the next
+	   cycle when an error occurs. */
+	next->output_more_immediate.branchAddress = prev->output_last.branchAddress;
+
+
 	/* disable interrupt, unless required by the IRQ interval */
 	if (prev_i % iso->irq_interval) {
 		prev->output_last.control &= cpu_to_le32(~(3 << 20)); /* no interrupt */

--------------050605030100080903060003--



