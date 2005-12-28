Message-ID: <43B29EA9.6090904@esat.kuleuven.ac.be>
From: Pieter Palmers <ppalmers@esat.kuleuven.ac.be>
MIME-Version: 1.0
Subject: Problems (bug?) when restarting ISO xmit/recv
Content-Type: multipart/mixed;
 boundary="------------020208050202060105000407"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 06:19:01 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------020208050202060105000407
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Can anybody shed light on the following problem. I'm trying to restart 
ISO xmit and/or recv streams. I have to do this to keep sync between an 
incoming and outgoing stream: when things go wrong (e.g. data supply 
buffer underrun), I have to restart the receive and send streams on the 
same cycle. I use the start_on_cycle parameter in the start functions. 
However they don't work as expected.

In order to illustrate the behaviour I've adapted Travis' example 
programs howdyget and howdysend to simulate the behaviour. What I want 
to achieve is that after NB_PACKETS_BEFORE_RESTART (=999) packets 
received/sent the reception/transmission stops and restarts some fixed 
amount of ISO cycles (NB_CYCLES_TO_SKIP) later. I attached the modified 
programs I use to test this, and according to my knowledge this should 
work. But it doesn't.

I also attached 2 log files of the program's output.
The first problem is in the howdyget.log. On the sending end there is an 
unmodified howdysend program (without restart). The receiving end is my 
modified howdyget program. The log file shows that the start_on_cycle 
parameter is ignored: we want it to start on cycle 7299 but the packet 
handler gets called for cycle 7280, which is nothing else than the next 
cycle.

A more problematic problem is when running the modified howdysend.c: 
after two restarts the program hangs. This time the start_on_cycle is 
used, but there is a strange first packet.

Can anybody inform me what is going wrong? My first guess would be that 
I have to re-init the transmission and/or reception but that wouldn't be 
logical (if so, why separate init and start?). I think something goes 
wrong elsewhere.

Can somebody reproduce this?

Thx,

Pieter




--------------020208050202060105000407
Content-Type: text/x-csrc;
 name="howdyget.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdyget.c"

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>

int last_cycle=0;
int packetcounter=0;
unsigned long lasttime;

static unsigned long getCurrentUTime() {
	struct timeval now;
	gettimeofday(&now, NULL);
	return now.tv_sec*1000000+now.tv_usec;
}

static enum raw1394_iso_disposition myISOGetter(raw1394handle_t handle,
		unsigned char *data,
		unsigned int len,
		unsigned char channel,
		unsigned char tag,
		unsigned char sy,
		unsigned int cycle,
		unsigned int dropped)
{
	//write(STDOUT_FILENO, data, len);
	unsigned long thistime=getCurrentUTime();
	
	data[len-3]=0;
	
	fprintf(stdout,"RECV [time %08u %04u] [cycle %04u] [packet %06u] [dropped %06u] [len %06d] [channel %02d] [tag 0x%02X] [sy 0x%02X] [%s]\n",thistime,thistime-lasttime,cycle,packetcounter,dropped,len,channel,tag,sy,data);
	fflush(stdout);
	
	if(dropped) printf("Dropped packets!\n");
	
	last_cycle=cycle;
	packetcounter++;
	
	lasttime=thistime;
		
	return RAW1394_ISO_DEFER;
}

int main(int argc, char **argv)
{
	int IEEE1394_CARD=0;
	raw1394handle_t handle;
	
	int cycle_to_start_on=-1;
	
	handle = raw1394_new_handle();
	if(!handle)
	{
		perror("raw1394_new_handle");
		return -1;
	}

	if(argc>1) {
		IEEE1394_CARD=atoi(argv[1]);
	}
	
	printf("Using card %d\n",IEEE1394_CARD);
	
	do
	{
		if (raw1394_get_port_info(handle, NULL, 0) < 0)
		{
			perror("raw1394_get_port_info");
			return 1;
        }
        raw1394_set_port(handle, IEEE1394_CARD);
	} while (errno == ESTALE);

	if(errno)
	{
		perror("raw1394_set_port");
		return 1;
	}
	
	printf("Init receive...\n");
	
	if(raw1394_iso_recv_init(handle,
				myISOGetter,
				2000,
				sizeof("Hello World 12345678\n"),
				63,
				RAW1394_DMA_DEFAULT,
				1000))
	{
		perror("raw1394_iso_recv_init");
		return 1;
	}
	
#define NB_PACKETS_BEFORE_RESTART 999
#define NB_CYCLES_TO_SKIP 20

	while(1) {
		packetcounter=0;
		
		printf("Start receive on cycle %d...\n",cycle_to_start_on);
		if(raw1394_iso_recv_start(handle, cycle_to_start_on, -1, -1))
		{
			perror("raw1394_iso_recv_start");
			return 1;
		}
		
		printf("Iterate...\n");
			
		while((packetcounter)<NB_PACKETS_BEFORE_RESTART)
		{
			if(raw1394_loop_iterate(handle))
			{
				perror("raw1394_loop_iterate");
				return 1;
			}
		}
		
		printf("Stop receive after cycle %d...\n",last_cycle);
		
		raw1394_iso_stop(handle);
		
		cycle_to_start_on=last_cycle+NB_CYCLES_TO_SKIP;
	}
	return 0;
}

--------------020208050202060105000407
Content-Type: text/x-log;
 name="howdyget.log"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdyget.log"

Using card 1
Init receive...
Start receive on cycle -1...
Iterate...
RECV [time 4216253797 4216253797] [cycle 5416] [packet 000000] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74524189]
RECV [time 4216254118 0321] [cycle 5417] [packet 000001] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74524190]
RECV [time 4216254230 0112] [cycle 5418] [packet 000002] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74524191]
RECV [time 4216254338 0108] [cycle 5419] [packet 000003] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74524192]

<...>

RECV [time 4217444425 0018] [cycle 7277] [packet 000996] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534050]
RECV [time 4217444483 0058] [cycle 7278] [packet 000997] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534051]
RECV [time 4217444501 0018] [cycle 7279] [packet 000998] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534052]
Stop receive after cycle 7279...
Start receive on cycle 7299...
Iterate...
RECV [time 4217444661 0160] [cycle 7280] [packet 000000] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534053]
RECV [time 4217444682 0021] [cycle 7281] [packet 000001] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534054]
RECV [time 4217444701 0019] [cycle 7282] [packet 000002] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534055]
RECV [time 4217444718 0017] [cycle 7283] [packet 000003] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74534056]

<...>

RECV [time 4218571311 0083] [cycle 0245] [packet 000996] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543018]
RECV [time 4218571405 0094] [cycle 0246] [packet 000997] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543019]
RECV [time 4218571490 0085] [cycle 0247] [packet 000998] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543020]
Stop receive after cycle 247...
Start receive on cycle 267...
Iterate...
RECV [time 4218571697 0207] [cycle 0248] [packet 000000] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543021]
RECV [time 4218571781 0084] [cycle 0249] [packet 000001] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543022]
RECV [time 4218571865 0084] [cycle 0250] [packet 000002] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543023]
RECV [time 4218571948 0083] [cycle 0251] [packet 000003] [dropped 000000] [len 000023] [channel 63] [tag 0x01] [sy 0x00] [Hello World 74543024]

<....>

--------------020208050202060105000407
Content-Type: text/x-csrc;
 name="howdysend.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdysend.c"

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <stdint.h>
#include <stdlib.h>

uint32_t count = 0;
int last_cycle=0;
int packetcounter=0;

unsigned long lasttime;

static unsigned long getCurrentUTime() {
	struct timeval now;
	gettimeofday(&now, NULL);
	return now.tv_sec*1000000+now.tv_usec;
}

static enum raw1394_iso_disposition myISOSender(raw1394handle_t handle,
		unsigned char *data,
		uint32_t *len,
		unsigned char *tag,
		unsigned char *sy,
		int32_t cycle,
		uint32_t dropped)
{
// 	printf("In handler\n");
	unsigned long thistime=getCurrentUTime();
	
	sprintf(data, "Hello World %8u\n", count++);
	fprintf(stdout,"SEND [time %08u %04u] [cycle %08u] [packet %06u] [dropped %06u]\n",thistime,thistime-lasttime,cycle, packetcounter,dropped);
	fflush(stdout);
	
	*len = strlen(data) + 2;
	*tag = 1;
	*sy = 0;
	if(dropped) printf("Dropped packets!\n");
	
	last_cycle=cycle;
	packetcounter++;
	
	lasttime=thistime;
	
	return RAW1394_ISO_DEFER;
}

int32_t myResetHandler(raw1394handle_t handle, uint32_t generation)
{	
	printf("Reset happened\n");	
	raw1394_iso_shutdown(handle);
	raw1394_update_generation(handle, generation);
	
	return 0;
}

int32_t main(int32_t argc, char **argv)
{
	int IEEE1394_CARD=0;
	raw1394handle_t handle;
	
	int cycle_to_start_on=-1;	

	handle = raw1394_new_handle();
	if(!handle)
	{
		perror("raw1394_new_handle");
		return -1;
	}

	if(argc>1) {
		IEEE1394_CARD=atoi(argv[1]);
	}
	
	printf("Using card %d\n",IEEE1394_CARD);
	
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

	if(raw1394_busreset_notify(handle, RAW1394_NOTIFY_ON))
	{
		perror("raw1394_busreset_notify");
		exit(1);
	}
	raw1394_set_bus_reset_handler(handle, myResetHandler);
	
	if(raw1394_iso_xmit_init(handle,
	   myISOSender,
	   2000,
	   sizeof("Hello World 12345678\n"),
	   63,
	   RAW1394_ISO_SPEED_400,
	   -1))
	{
		perror("raw1394_iso_xmit_init");
		exit(1);
	}

	#define NB_PACKETS_BEFORE_RESTART 999
	#define NB_CYCLES_TO_SKIP 100

	while(1) {
		packetcounter=0;
		printf("Start xmit on cycle %d...\n",cycle_to_start_on);
		if(raw1394_iso_xmit_start(handle, cycle_to_start_on, -1))
		{
			perror("raw1394_iso_xmit_start");
			exit(1);
		}
		
		printf("Iterate...\n");
			
		while((packetcounter)<NB_PACKETS_BEFORE_RESTART)
		{
			if(raw1394_loop_iterate(handle))
			{
				perror("raw1394_loop_iterate");
				return 1;
			}
		}
		
		printf("Stop xmit after cycle %d...\n",last_cycle);
		
		raw1394_iso_stop(handle);
		
		cycle_to_start_on=last_cycle+NB_CYCLES_TO_SKIP;
	}	
	return 0;
}

--------------020208050202060105000407
Content-Type: text/x-log;
 name="howdysend.log"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdysend.log"

Using card 1
Start xmit on cycle -1...
Iterate...
SEND [time 3978252540 3978252540] [cycle 4294967295] [packet 000000] [dropped 000000]
SEND [time 3978252615 0075] [cycle 00000000] [packet 000001] [dropped 000000]
SEND [time 3978252632 0017] [cycle 00000001] [packet 000002] [dropped 000000]
SEND [time 3978252646 0014] [cycle 00000002] [packet 000003] [dropped 000000]

<...>

SEND [time 3978324273 0014] [cycle 00000995] [packet 000996] [dropped 000000]
SEND [time 3978324302 0029] [cycle 00000996] [packet 000997] [dropped 000000]
SEND [time 3978324318 0016] [cycle 00000997] [packet 000998] [dropped 000000]
Stop xmit after cycle 997...
Start xmit on cycle 1097...
Iterate...
SEND [time 3978324341 0023] [cycle 00001097] [packet 000000] [dropped 000000]
SEND [time 3978324356 0015] [cycle 00001098] [packet 000001] [dropped 000000]
SEND [time 3978324370 0014] [cycle 00001099] [packet 000002] [dropped 000000]

<...>

SEND [time 3978339219 0015] [cycle 00002093] [packet 000996] [dropped 000000]
SEND [time 3978339233 0014] [cycle 00002094] [packet 000997] [dropped 000000]
SEND [time 3978339247 0014] [cycle 00002095] [packet 000998] [dropped 000000]
Stop xmit after cycle 2095...
Start xmit on cycle 2195...
Iterate...
SEND [time 3978339263 0016] [cycle 00002195] [packet 000000] [dropped 000000]
SEND [time 3978339277 0014] [cycle 00002196] [packet 000001] [dropped 000000]

--------------020208050202060105000407--



