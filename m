Message-ID: <3DC2E026.3070203@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: ISO testing problems
Content-Type: multipart/mixed;
 boundary="------------030502080809080408020306"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  1 13:13:21 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------030502080809080408020306
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

I still am not having any luck getting simple PC-2-PC iso xmission 
working. Dan, I can compile dvin/dvout, but can I use them to verify 
pc-2-pc comms? Attached is the simpler of my pc-2-pc attempts. I tried 
to copy it as directly from dvin/dvout as much as possible. Only real 
difference is the actual amount of work the handlers do.

At this point, I'm beginning to wonder about my hardware. If anyone else 
with two computers and a firewire cable between them were able to test 
them and either verify my results are invalidate them, I would be 
forever grateful.

When I run these programs, I get the following:

travis@aedv-tgriggs8:~/firewire/tests$ howdyget
Iterate


and


travis@aedv-tgriggs8:~/firewire/tests$ howdysend
iterate
In handler
raw1394_loop_iterate: Success


IOW, the sender is returning an error on iterate, but perror is set to 
Success. Any idea what gives?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------030502080809080408020306
Content-Type: text/x-csrc;
 name="howdyget.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdyget.c"

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>

int myISOGetter(raw1394handle_t handle,
		unsigned char *data,
		unsigned int len,
		unsigned char channel,
		unsigned char tag,
		unsigned char sy,
		unsigned int cycle,
		unsigned int dropped)
{
printf("in handler\n");
	write(STDOUT_FILENO, data, len);
	if(dropped) printf("Dropped packets!\n");
	return 1;
}

int main(int argc, char **argv)
{
	raw1394handle_t handle;
	unsigned count = 0;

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
        raw1394_set_port(handle, 0);
	} while (errno == ESTALE);

	if(errno)
	{
		perror("raw1394_set_port");
		return 1;
	}

	if(raw1394_iso_recv_init(handle,
				myISOGetter,
				2000,
				sizeof("Hello World 12345678\n"),
				63,
				1000))
	{
		perror("raw1394_iso_recv_init");
		return 1;
	}

	if(raw1394_iso_recv_start(handle, -1))
	{
		perror("raw1394_iso_recv_start");
		return 1;
	}
	
	while(1)
	{
printf("Iterate\n");
		if(raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	return 0;
}

--------------030502080809080408020306
Content-Type: text/x-csrc;
 name="howdysend.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="howdysend.c"

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>

unsigned int count = 0;

int myISOSender(raw1394handle_t handle,
		unsigned char *data,
		unsigned int *len,
		unsigned char *tag,
		unsigned char *sy,
		unsigned int cycle,
		unsigned int dropped)
{
printf("In handler\n");
	sprintf(data, "Hello World %08X\n", count++);
	*len = sizeof("Hello World 12345678\n");
	*tag = 1;
	*sy = 0;
	if(dropped) printf("Dropped packets!\n");
	return 1;
}

int main(int argc, char **argv)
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
        raw1394_set_port(handle, 0);
	} while (errno == ESTALE);

	if(errno)
	{
		perror("raw1394_set_port");
		return 1;
	}

	if(raw1394_iso_xmit_init(handle,
				myISOSender,
				2000,
				sizeof("Hello World 12345678\n"),
				63,
				RAW1394_ISO_SPEED_100,
				-1))
	{
		perror("raw1394_iso_xmit_init");
		return 1;
	}

	if(raw1394_iso_xmit_start(handle, 0, 50))
	{
		perror("raw1394_iso_xmit_start");
		return 1;
	}
	
	while(1)
	{
printf("iterate\n");
		if(raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	return 0;
}

--------------030502080809080408020306--




