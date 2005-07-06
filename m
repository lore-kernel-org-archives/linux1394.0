Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <dd5af1361036ad05e4ea27cb6e261a68@pocketinet.com>
Content-Type: multipart/mixed; boundary=Apple-Mail-3-657934198
From: Travis Griggs <tgriggs@pocketinet.com>
Subject: problems with VIA VT6306L chipsets
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 18:19:18 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--Apple-Mail-3-657934198
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit

Some of this was hinted at with earlier posts which Dan Dennedy was 
kind enough to reply to. We've been using IOGear cards, with what I 
believe is a TI 1394 chipset. With Dan's latest xmit fixes, these 
appear to be pretty stable for us. Much thanks.

For a separate product, we've been in search of a card with more iso 
recv contexts (we need 6, and many of the chipsets seem to do the bare 
minimum of 4--it is the chipset that sets this limit, right?). We've 
found one with the VIA VT6306L chipset (you have to have the "L", 
without the "L" it only has 4, we're thinking: "Yeah, the L stands for 
_L_ots").

The problem is, when I plug this card in and run the same kind of test 
that makes me feel good about the IOGear card, it doesn't go so well. 
Recv hangs indefinitely pretty quick. I'm note sure the best way to 
proceed. I can go back into driver hacking mode, something I'm only a 
newbie at, but need to be better, but am also under huge schedule 
pressure right now. If someone else knows of another chipset that 
provides 8 recv contexts, I'd happily give that a try. I'd be willing 
to send some of these cards (or send you money so you can run down to 
Fry's and buy some) or a combination of both, or... the point is, we're 
pretty desperate to see stable send/recv with one of these 8 recv 
context cards. The test program we use is attached (it's a slightly 
modified version of one I posted a while back). To test with it, we 
fire up to machines, plug 'em together with a 1394 cable, and execute 
something like:

box1:root# ./lotsasend -1 -2 -3 -4
box2:root# ./lotsasend 1 2 3 4

--
Travis Griggs
Objologist
"There are a thousand hacking at the branches of evil to one who is 
striking at the root"-- Henry David Thoreau


--Apple-Mail-3-657934198
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	x-unix-mode=0644;
	name="lotsasend.c"
Content-Disposition: attachment;
	filename=lotsasend.c

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <stdint.h>
#include <unistd.h>
#include <stdlib.h>
#include <sys/poll.h>
#include <sys/mman.h>
#include <sched.h>
#include <pthread.h>
#include <string.h>

#define PACKET_SIZE 24

typedef struct
{
	uint32_t channel;
	raw1394handle_t handle;
	uint32_t count;
	pthread_t thread;
} UserData, *pUserData;

UserData datas[64];

static enum raw1394_iso_disposition xmitCallback(raw1394handle_t handle,
		unsigned char *data,
		uint32_t *len,
		unsigned char *tag,
		unsigned char *sy,
		int32_t cycle,
		uint32_t dropped)
{
	pUserData userData = (pUserData)raw1394_get_userdata(handle);
	*len = 0;
	*tag = 2;
	*sy = 0;
	if (cycle >= 0 && cycle & 1)
	{
		*tag = 0;
		*len = PACKET_SIZE;
		userData->count++;
		for (int32_t i = 0; i < PACKET_SIZE; i+= sizeof(uint32_t))
		{
			*(uint32_t*)(data + i) = userData->count;
		}
	}

	if (dropped) printf("Xmit dropped %u packets! (channel %d)\n", dropped, userData->channel);

	return RAW1394_ISO_OK;
}

static enum raw1394_iso_disposition recvCallback(raw1394handle_t handle,
							uint8_t *data,
							uint32_t len,
							uint8_t channel,
							uint8_t tag,
							uint8_t sy,
							uint32_t cycle,
							uint32_t dropped)
{
	pUserData userData = (pUserData)raw1394_get_userdata(handle);

	if (len == 0) return RAW1394_ISO_OK;

	for (int32_t i = 0; i < PACKET_SIZE; i+= sizeof(uint32_t))
	{
		if ((*(uint32_t*)(data + i) - 1) != userData->count)
		{
			printf("%d[%d] - 1 != %d (channel %d)\n", *(uint32_t*)(data + i), i, userData->count, userData->channel);
			break;
		}
	}

	userData->count = *((uint32_t*)data);

	if (dropped) printf("Recv dropped %u packets! (channel %d)\n", dropped, userData->channel);

	return RAW1394_ISO_OK;
}

void prepareXmit(raw1394handle_t handle)
{
	if(raw1394_iso_xmit_init(handle,
				xmitCallback,
				16,
				PACKET_SIZE + 8,
				((pUserData)raw1394_get_userdata(handle))->channel,
				RAW1394_ISO_SPEED_400,
				4))
	{
		perror("raw1394_iso_xmit_init");
		exit(1);
	}

	if(raw1394_iso_xmit_start(handle, -1, 0))
	{
		perror("raw1394_iso_xmit_start");
		exit(1);
	}
}

void prepareRecv(raw1394handle_t handle)
{
	if(raw1394_iso_recv_init(handle,
				recvCallback,
				400,
				256 + 8,
				((pUserData)raw1394_get_userdata(handle))->channel,
				RAW1394_DMA_PACKET_PER_BUFFER,
				1))
	{
		perror("raw1394_iso_recv_init");
		exit(1);
	}

	if(raw1394_iso_recv_start(handle, -1, 1, 0))
	{
		perror("raw1394_iso_recv_start");
		exit(1);
	}
}

int32_t xmitResetHandler(raw1394handle_t handle, uint32_t generation)
{	
	printf("Reset happened\n");	
	raw1394_iso_shutdown(handle);
	raw1394_update_generation(handle, generation);
	prepareXmit(handle);
	return 0;
}

int32_t recvResetHandler(raw1394handle_t handle, uint32_t generation)
{	
	printf("Reset happened\n");	
	raw1394_iso_shutdown(handle);
	raw1394_update_generation(handle, generation);
	prepareRecv(handle);
	return 0;
}

void realTime(uint32_t priority)
{
	struct sched_param p;
	p.sched_priority = priority;
	if(sched_setscheduler(0, SCHED_RR, &p))
	{
		perror("sched_setscheduler");
	}
}

void* recvThread(void* arg)
{
	pUserData data = (pUserData)arg;
	realTime(1);

	raw1394handle_t handle = raw1394_new_handle_on_port(0);
	if (handle == NULL)
	{
		perror("raw1394_new_handle");
		exit(1);
	}

	data->handle = handle;
	raw1394_set_userdata(handle, (void*)data);
	
	prepareRecv(handle);

	if(raw1394_busreset_notify(handle, RAW1394_NOTIFY_ON))
	{
		perror("raw1394_busreset_notify");
		exit(1);
	}
	raw1394_set_bus_reset_handler(handle, recvResetHandler);

	uint64_t update = data->channel * 200;

	while (1)
	{
		struct pollfd dataPoll;
		dataPoll.fd = raw1394_get_fd(handle);
		dataPoll.events = POLLIN;
		dataPoll.revents = 0;
	
		if(poll(&dataPoll, 1, 5000) == 0)
		{
			printf("No recv data (channel %d)\n", data->channel);
		}

		if (raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			exit(1);
		}

		if (data->count - update >= 20000)
		{
			printf("received %f GB (channel %u)\n", (double)(data->count * PACKET_SIZE) / 1e9, data->channel);
			update = data->count;
		}
	}
	return 0;
}

void printNow()
{
	char buffer [512];

	time_t value = time(NULL);
	
	strftime(buffer, sizeof(buffer), "%T\n", localtime(&value));
	printf(buffer);
}

void* xmitThread(void* arg)
{
	pUserData data = (pUserData)arg;
	realTime(2);

	raw1394handle_t handle = raw1394_new_handle_on_port(0);
	if (handle == NULL)
	{
		perror("raw1394_new_handle");
		exit(1);
	}

	data->handle = handle;
	raw1394_set_userdata(handle, (void*)data);
	
	prepareXmit(handle);

	if(raw1394_busreset_notify(handle, RAW1394_NOTIFY_ON))
	{
		perror("raw1394_busreset_notify");
		exit(1);
	}
	raw1394_set_bus_reset_handler(handle, xmitResetHandler);

	uint64_t update = data->channel * 100;

	while (1)
	{
		struct pollfd dataPoll;
		dataPoll.fd = raw1394_get_fd(handle);
		dataPoll.events = POLLIN;
		dataPoll.revents = 0;
	
		if(poll(&dataPoll, 1, 5000) == 0)
		{
			printNow();
			printf("This cornhole-of-a-program wingnutted on me! (channel %d)\n", data->channel);
			exit(1);
		}

		if (raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			exit(1);
		}

		if (data->count - update >= 20000)
		{
			printf("sent %f GB (channel %u)\n", (double)(data->count * PACKET_SIZE) / 1e9, data->channel);
			update = data->count;
		}
	}
	return 0;
}

int32_t main(int32_t argc, char** argv)
{
	if(mlockall(MCL_CURRENT | MCL_FUTURE))
	{
		perror("mlockall");
	}

	memset(datas, 0, sizeof(datas));

	for (int32_t index = 1; index < argc; index++)
	{
		int32_t channel = atoi(argv[index]);
		if (channel == 0)
		{
			printf("Don't use 0, I can't tell whether it's read or write\n");
			exit(1);
		}

		int32_t isForWriting = (channel < 0);
		if (isForWriting) channel = -channel;

		pUserData data = datas + channel;
		if (data->thread != 0)
		{
			printf("can't use the same channel (%d) for both reading and writing\n", channel);
			exit(1);
		}

		data->channel = channel;
		
		if (isForWriting)
		{
			if (pthread_create(&data->thread, NULL, xmitThread, (void*)data))
			{
				perror("pthread_create()");
				exit(1);
			}
		}
		else
		{
			if (pthread_create(&data->thread, NULL, recvThread, (void*)data))
			{
				perror("pthread_create()");
				exit(1);
			}
		}
	}


	// wait for something
	for (int32_t index = 0; index < 64; index++)
	{
		if (datas[index].thread != 0)
		{
			pthread_join(datas[index].thread, NULL);
		}
	}
}

--Apple-Mail-3-657934198--




