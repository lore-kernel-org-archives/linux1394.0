Message-ID: <3DBDAF87.6090606@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
Content-Type: multipart/mixed;
 boundary="------------020505070805080107080809"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 13:44:08 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------020505070805080107080809
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Maas wrote:
> Hi all - I'm making very good progress on rawiso.
> 
> I need to tweak a few minor things with the implementation, but I
> think the API is basically done now.
> 
> I have looked at the PCILynx documentation and I don't see any
> problems with supporting the API. (I don't immediately see how to do
> start-on-cycle, but I'm sure it's possible given the enormous
> flexibility of the chipset...)
> 
> I have changed from an event-loop API to a callback API, to fit in
> better with the other parts of libraw1394.
> 
> I've written a chapter for the libraw1394 documentation on the new
> API. You can see it on my webserver here:
> 
> http://dcine.dyndns.org/stuff/libraw1394-doc/
> 

Dan (and others), it sounds like you guys are making lots of good 
progress I'm excited. I've dl'ed and rebuilt with the most recent rawiso 
branches today. Here's my thoughts and questions at this point:

1) Any ideas why the attached programs don't work. They're just simple 
xmission/reception of Hello World with an incrementing counter. When I 
fire them up (the sender on one pc and the getter on the other), the 
sender happily flips back and forth between iterate and handler. But the 
getter just stalls at the first iterate. At least it doesn't hang the 
machine any more though :)

2) The docs were much appreciated. The one outstanding question I had, 
was what a handler should return. In the end, I decided it should return 
a non-zero value for success?

3) This is a very naive question. And it may just invalidate the only 
dumb question is the unasked one... but i gotta know. These cards I'm 
using have three physical connectors. From an API point of view, do 
these map to ports? Are the port numbers dynamic or hard coded to their 
position? Just trying to figure out how to associate the API with what 
the actual interface the card presents is.

4) In our end application, we'll have one fast PC receiving ISO data 
from up to four image processing sources. Each IP source will have an 
ISO channel allocated to it. This means that we want to recieve on 
multiple channels simmultaneously. Do I infer correctly, that from the 
reception point of view, nothing really changes from sample program, but 
that I'll branch off of the channel argument in my handler. What about 
transmission though. I'd like to use another PC to simulate the 4 
parallel iso streams, am I going to be able to do this? I see 
documentation that says something to the effect that you only get one 
channel associated with a given handle.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------020505070805080107080809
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
				0,
				RAW1394_ISO_SPEED_100,
				-1))
	{
		perror("raw1394_iso_xmit_init");
		return 1;
	}

	if(raw1394_iso_xmit_start(handle, -1, 0))
	{
		perror("raw1394_iso_xmit_start");
		return 1;
	}
	
	while(1)
	{
printf("iterate\n");
		raw1394_loop_iterate(handle);
	}
	return 0;
}

--------------020505070805080107080809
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
				0,
				RAW1394_ISO_SPEED_100,
				-1))
	{
		perror("raw1394_iso_recv_init");
		return 1;
	}

	if(raw1394_iso_recv_start(handle, -1))
	{
		perror("raw1394_iso_xmit_start");
		return 1;
	}
	
	while(1)
	{
printf("Iterate\n");
		raw1394_loop_iterate(handle);
	}
	return 0;
}

--------------020505070805080107080809--




