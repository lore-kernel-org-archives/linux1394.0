Message-ID: <3E2F05F3.3050608@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: threaded set port that breaks example
Content-Type: multipart/mixed;
 boundary="------------040408050204080201050002"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 12:59:07 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------040408050204080201050002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

As promised, I've eaten, here's an example of code that fails the second 
attempt to attach to the port. I am not using the latest latest versions 
of libraw/ieee (I think I'm at 746/100). I'll go and get the new ones 
and see if that fixes things. Barring that, I'm hoping someone else sees 
something that I've missed, or can tell me how to make the attached work.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------040408050204080201050002
Content-Type: text/x-csrc;
 name="example.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="example.c"

#include <pthread.h>
#include <libraw1394/raw1394.h>
#include <errno.h>
#include <stdint.h>

raw1394handle_t readHandle, writeHandle;

static enum raw1394_iso_disposition readCallback(raw1394handle_t handle,
						unsigned char *data,
						uint32_t len,
						unsigned char channel,
						unsigned char tag,
						unsigned char sy,
						uint32_t cycle,
						uint32_t dropped)
{
	return RAW1394_ISO_OK;
}

void readLoop(void *ignored)
{
	while(1)
	{
		if(raw1394_loop_iterate(readHandle))
		{
			perror("raw1394_loop_iterate()");
		}
	}
}

int main(int argc, char**argv)
{
	pthread_t readThread;
	readHandle = raw1394_new_handle();
	if(!readHandle) {
		perror("raw1394_new_handle");
		exit(1);
	}
	do {
		if(raw1394_get_port_info(readHandle, NULL, 0) < 0) {
			perror("raw1394_get_port_info");
			exit(1);
		}
        raw1394_set_port(readHandle, 0);
	} while (errno == ESTALE);
	if(errno)
	{
		perror("raw1394_set_port");
		exit(1);
	}
	if(raw1394_iso_multichannel_recv_init(readHandle,
					      readCallback,
					      256,
					      4000,
					      -1))
	{
		perror("raw1394_iso_recv_init");
		exit(1);
	}
	if(raw1394_iso_recv_start(readHandle, -1, -1, 0)) // match only tags of 0
	{
		perror("raw1394_iso_recv_start");
		exit(1);
	}
	if(pthread_create(&readThread, NULL, (void*)readLoop, NULL))
	{
		perror("pthread_create()");
		exit(1);
	}
	writeHandle = raw1394_new_handle();
	if(!writeHandle) {
		perror("raw1394_new_handle");
		exit(1);
	}
	do {
		if(raw1394_get_port_info(writeHandle, NULL, 0) < 0) {
			perror("raw1394_get_port_info");
			exit(1);
		}
        raw1394_set_port(writeHandle, 0);
	} while (errno == ESTALE || errno == EINTR);
	if(errno)
	{
		perror("raw1394_set_port");
		exit(1);
	}
	pthread_join(readThread, NULL);
}

--------------040408050204080201050002--




