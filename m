From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: threaded set port that breaks example
Message-ID: <20030131161948.A20573@morpheus>
References: <3E2F05F3.3050608@keyww.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="zhXaljGHf11kAtnf"
Content-Disposition: inline
In-Reply-To: <3E2F05F3.3050608@keyww.com>; from tgriggs@keyww.com on Wed, Jan 22, 2003 at 12:58:27PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 13:20:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

--zhXaljGHf11kAtnf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Attached is a fixed version that works for me.

The problem was the following code:

do {
     if(raw1394_get_port_info(writeHandle, NULL, 0) < 0) {
             perror("raw1394_get_port_info");
             exit(1);
     }
     raw1394_set_port(writeHandle, 0);
     /* no check for success/failure */
} while (errno == ESTALE || errno == EINTR);

Note that errno will be checked even if raw1394_set_port() returns
zero (success). errno has no meaning unless something fails. In this
case, errno was set to EINTR by a previous, unrelated system
call. raw1394_set_port() succeeded, but the do {} loop was incorrectly
executed a second time due to errno still being set to EINTR. On the
second run through the loop, libraw barfed because the handle was
already bound to a card.

I've refactored your code slightly - the handle initialization is
broken out into a separate function, new_handle(), that works a bit
better I think:

// utility function: allocate a new handle and bind it to a card
raw1394handle_t new_handle(int port)
{
        raw1394handle_t handle = raw1394_new_handle();
        if(!handle) {
                perror("raw1394_new_handle");
                exit(1);
        }

tryagain:
        if(raw1394_get_port_info(handle, NULL, 0) < 0) {
                perror("raw1394_get_port_info");
                exit(1);
        }

        if(raw1394_set_port(handle, port)) {
		/* only check errno if set_port() fails */
                if(errno == ESTALE || errno == EINTR)
                        goto tryagain;
                perror("raw1394_set_port");
                exit(1);
        }

        return handle;
}

Some other comments:

- the receive handle was set up for multi-channel operation but no
channels were listened to. (I assume you knew this :)

- it is better not to call iso_recv_start() and iso_xmit_start() until
all other initialization is finished. This is to avoid immediate
buffer under/over-flow while peforming time-consuming initialization
steps. In thread.c I moved the recv_start() into readLoop(), so that
it happens after pthread_create() (which is a potentially
time-consuming function). Also, if you are using more than one raw1394
handle, it is better to initialize all the handles first, and then
recv_start() or xmit_start() on each handle.

- when compiling multi-threaded programs on Linux it is important to
add -D_REENTRANT to the compiler flags. (Recent versions of gcc may do
this automatically, but I'd add it just to be sure :)

Hope this helps!

Dna

--zhXaljGHf11kAtnf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="thread.c"

#include <pthread.h>
#include <libraw1394/raw1394.h>
#include <errno.h>
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>

// utility function: set up a new raw1394 handle
raw1394handle_t new_handle(int port)
{
	raw1394handle_t handle = raw1394_new_handle();
	if(!handle) {
		perror("raw1394_new_handle");
		exit(1);
	}

tryagain:
	if(raw1394_get_port_info(handle, NULL, 0) < 0) {
		perror("raw1394_get_port_info");
		exit(1);
	}

	if(raw1394_set_port(handle, port)) {
		if(errno == ESTALE || errno == EINTR)
			goto tryagain;
		perror("raw1394_set_port");
		exit(1);
	}

	return handle;
}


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
	printf("readCallback cycle %04u len %u\n", cycle, len);
	return RAW1394_ISO_OK;
}

void readLoop(void *ignored)
{
	if(raw1394_iso_recv_start(readHandle, -1, -1, -1))
	{
		perror("raw1394_iso_recv_start");
		exit(1);
	}
	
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
	int i;
	
	readHandle = new_handle(0);
	writeHandle = new_handle(0);
	
	if(raw1394_iso_multichannel_recv_init(readHandle,
					      readCallback,
					      256,
					      4000,
					      -1))
	{
		perror("raw1394_iso_recv_init");
		exit(1);
	}

	for(i = 0; i < 64; i++) {
		if(raw1394_iso_recv_listen_channel(readHandle, i)) {
			perror("raw1394_iso_recv_listen_channel");
			return 1;
		}
	}

	if(pthread_create(&readThread, NULL, (void*)readLoop, NULL))
	{
		perror("pthread_create");
		exit(1);
	}
	
	pthread_join(readThread, NULL);

	return 0;
}

--zhXaljGHf11kAtnf--



