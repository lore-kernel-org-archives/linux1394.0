Message-ID: <404CF2A8.8060004@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: rawiso issues
Content-Type: multipart/mixed;
	boundary="------------020404030109010307030909"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  8 14:43:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>
Cc: Dan Maas <dmaas@maasdigital.com>

This is a multi-part message in MIME format.

--------------020404030109010307030909
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit

We have a system that sends 4M (1024x1024x32bit) images over iso 
channels. It sends them in 2048 wide packets. It sets the sync bit of 
the first packet to 1. We have a C library used by various programs to 
"get" this image. The source code is attached for the interested. We are 
running a stock 2.6.1 kernel patched with svn# 1105 of the driver and 
svn# 139 of libraw.

We have had a number of problems getting this to work. They seem to crop 
up when we "stress" the system by taking pictures fast. The biggest 
problem has been the "timeout". We tried using poll. We were frequently 
able to get the call to stall forever on the poll call. So we 
implemented an alternate branch which is a busy-loop implementation. 
When the poll goes bad... the only way to get things working again is 
rmmod/modprobe.

Even with the busy spin, we still get somewhat frequent timeouts. The 
weird thing is, we have a bus analyzer... it shows that the data is 
getting on the bus. Every time. In those cases, we just never see any of 
the data.

We also have noticed we don't seem to need the flush call. We either get 
all the data timely or not. If we don't it's almost always that we get 
none. We've seen few (if any) cases that could be explained by "you got 
a bunch of data, but not the last little bit".

Another thing we noticed was that unless we called all three "stop" 
functions at the end (stop, shutdown, destroy), under stress, we often 
didn't seem to get cleaned up fast enough to reinvoke.

Any insights/thoughts/suggestions are greatly appreciated. TIA

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein



-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.

--------------020404030109010307030909
Content-Type: text/x-c-header;
	name="get1394Image.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="get1394Image.h"

#ifndef get1394Image_h
#define get1394Image_h

#include <stdint.h>

typedef struct
{
	char* label;
	uint32_t lineno;
	int32_t theErrno;
	char* printErrno;
} ErrorData, *pErrorData;

typedef struct
{
	uint32_t* pixels;
	uint32_t pixelsGrabbed;
	uint32_t pixelsToGrab;
	uint32_t syncReceived;
	int32_t dropped;
	ErrorData errorData;
} UserData, *pUserData;

typedef uint32_t (*DroppedHandler)(uint32_t);
typedef void (*CycleCountHandler)(uint32_t);

void grab(pUserData userData, uint32_t packetWidth, int32_t ms_timeout);
void setHandlers(DroppedHandler dropped, CycleCountHandler cycleCount);

#endif


--------------020404030109010307030909
Content-Type: text/plain;	name="Makefile"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="Makefile"

CFLAGS = -Wall -g -Os
OBJS = get1394Image.o
HEADERS = get1394Image.h

all: get1394Image.so

get1394Image.so: $(OBJS) $(HEADERS)
	gcc $(CFLAGS) -shared -o get1394Image.so $(OBJS) -lraw1394

package: get1394Image.so
	-@mkdir -p package/usr/local/lib
	@cp get1394Image.so package/usr/local/lib
	@makedebpkg package

clean:
	$(RM) $(OBJS) get1394Image.so


--------------020404030109010307030909
Content-Type: text/x-c;
	name="get1394Image.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="get1394Image.c"

#include "get1394Image.h"
#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>
#include <string.h>
#include <fcntl.h>
#include <time.h>
#include <sys/time.h>
#include <sys/poll.h>

static DroppedHandler droppedHandler = NULL;
static CycleCountHandler cycleCountHandler = NULL;

static uint32_t hasDroppedPackets(pUserData userData, uint32_t dropped)
{
	if (dropped == 0) return 0;

	userData->dropped += dropped;
	
	if (droppedHandler != NULL) 
	{
		return droppedHandler(dropped);
	}
	else
	{
		return 1;
	}
}

static uint32_t hasReceivedSync(pUserData userData, unsigned char syncBits)
{
	if (syncBits != 0)
	{
		userData->syncReceived = 1;
	}
	
	return userData->syncReceived;
}

static enum raw1394_iso_disposition callback(
		raw1394handle_t handle,
		unsigned char *data,
		unsigned int length,
		unsigned char channel,
		unsigned char tag,
		unsigned char syncBits,
		unsigned int cycle,
		unsigned int dropped)
{
	pUserData userData = (pUserData)raw1394_get_userdata(handle);

	if (hasDroppedPackets(userData, dropped)) return RAW1394_ISO_ERROR;
	if (length == 0) return RAW1394_ISO_OK;
	if (!hasReceivedSync(userData, syncBits)) return RAW1394_ISO_OK;
	
	if (cycleCountHandler != NULL)
	{
		cycleCountHandler(cycle);
	}

	uint32_t* srcPixel = (uint32_t*)data;
	uint32_t* stopPixel = (uint32_t*)(data + length);
	uint32_t* destPixel = userData->pixels + userData->pixelsGrabbed;
	
	while (userData->pixelsGrabbed != userData->pixelsToGrab && srcPixel < stopPixel)
	{
		*destPixel++ = *srcPixel++;
		userData->pixelsGrabbed++;
	}
	return RAW1394_ISO_OK;
}

static uint32_t now()
{
	struct timeval now;
	gettimeofday(&now, NULL);
	return now.tv_sec * 1000 + now.tv_usec / 1000;
}

static void fillOutError(pUserData userData, int32_t lineno, int32_t errCode, char* label)
{
	userData->errorData.label = label;
	userData->errorData.lineno = lineno;
	userData->errorData.theErrno = errCode;
	userData->errorData.printErrno = errCode != 0 ? strerror(errCode) : NULL;
}

static int32_t startReception(pUserData userData, raw1394handle_t handle, uint32_t packetWidth)
{
	const uint8_t channel = 16;
	if(raw1394_iso_recv_init(handle,
							 callback,
							 1000,
							 packetWidth,
							 channel,
							 RAW1394_DMA_DEFAULT,
							 100))
	{
		fillOutError(userData, __LINE__, errno, "iso_recv_init"); 
		return userData->errorData.theErrno;
	}
	
	if(raw1394_iso_recv_start(handle, -1, 0xF, -1))
	{
		fillOutError(userData, __LINE__, errno, "iso_recv_start"); 
		return userData->errorData.theErrno;
	}
	return 0;
}

static void doGrabUsingPoll(pUserData userData, raw1394handle_t handle, uint32_t packetWidth, int32_t ms_timeout)
{
	if (startReception(userData, handle, packetWidth) != 0) return;
	
	int fd = raw1394_get_fd(handle);
	while(userData->pixelsGrabbed < userData->pixelsToGrab)
	{
		struct pollfd dataPoll;
		dataPoll.fd = fd;
		dataPoll.events = POLLIN;
		dataPoll.revents = 0;
		if(!poll(&dataPoll, 1, ms_timeout))
		{
			fillOutError(userData, __LINE__, ETIMEDOUT, "poll"); 
			return;
		}

		int32_t iterateResult = raw1394_loop_iterate(handle);
		if (iterateResult != 0)
		{
			char label[BUFSIZ];
			sprintf(label, "loop iterate=%d", iterateResult);
			fillOutError(userData, __LINE__, errno, label);
			return;
		}
	}
}

static void doGrabUsingBusyWait(pUserData userData, raw1394handle_t handle, uint32_t packetWidth, int32_t ms_timeout)
{
	int fd = raw1394_get_fd(handle);
	fcntl(fd, F_SETFL, O_NONBLOCK | fcntl(fd, F_GETFL));
	
	if (startReception(userData, handle, packetWidth) != 0) return;

	uint32_t start = now();
	while((userData->pixelsGrabbed < userData->pixelsToGrab))
	{
		if((now() - start) > ms_timeout)
		{
			fillOutError(userData, __LINE__, ETIMEDOUT, "busy wait timed out");
			return;
		}
		int32_t iterateResult = raw1394_loop_iterate(handle);
		if (!(iterateResult == 0 || iterateResult == -1))
		{
			static char label[BUFSIZ];
			sprintf(label, "loop iterate=%d", iterateResult);
			fillOutError(userData, __LINE__, errno, label);
			return;
		}
	}
}

static void doGrab(pUserData userData, raw1394handle_t handle, uint32_t packetWidth, int32_t ms_timeout)
{
	raw1394_set_userdata(handle, userData);

	if(ms_timeout >= 0)
	{
		doGrabUsingBusyWait(userData, handle, packetWidth, ms_timeout);		
	}
	else
	{
		doGrabUsingPoll(userData, handle, packetWidth, -ms_timeout);
	}
}

void grab(pUserData userData, uint32_t packetWidth, int32_t ms_timeout)
{
	userData->pixelsGrabbed = 0;
	userData->syncReceived = 0;
	userData->dropped = 0;
	fillOutError(userData, 0, 0, NULL);

	const uint32_t card = 0;
	raw1394handle_t handle = raw1394_new_handle_on_port(card);
	if(!handle)
	{
		fillOutError(userData, __LINE__, errno, "new_handle_on_port"); 
		return;
	}

	doGrab(userData, handle, packetWidth, ms_timeout);
	
	raw1394_iso_stop(handle);
	raw1394_iso_shutdown(handle);
	raw1394_destroy_handle(handle);
}

void setHandlers(DroppedHandler dropped, CycleCountHandler cycleCount)
{
	droppedHandler = dropped;
	cycleCountHandler = cycleCount;
}


--------------020404030109010307030909--




