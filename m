From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Simple keyboard send app is looping...
Message-ID: <20030122005825.A2439@morpheus>
References: <1043186820.2346.27.camel@defiant>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="8t9RHnE3ZwKMSgU+"
Content-Disposition: inline
In-Reply-To: <1043186820.2346.27.camel@defiant>; from mike@ThePTRGroup.com on Tue, Jan 21, 2003 at 05:07:00PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 21:59:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Anderson <mike@ThePTRGroup.com>
Cc: linux1394-devel@lists.sourceforge.net

--8t9RHnE3ZwKMSgU+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Mike - thanks for your interest in the new ISO API!

I've attached fixed-up versions of input.c and output.c. These work
for me; give them a try.

I apologize for not having more extensive documentation for the ISO
API. It is very new and until now was not stable enough to
document. When I find some time in the near future I will re-write the
docs...

Travis was right about the API - there are two distinct ways to use
it: "streaming" and "blocking". Your program was attempting to use the
streaming API when it probably should use the blocking API...

"Streaming" is for high-performance applications where you expect to
send a packet every single cycle, and when you need to know the exact
cycle counter value for each packet. (e.g. this applies to the IEC
61883 streaming protocols like DV and MPEG-2). The "streaming" API
drives your application through a callback (the xmit handler) that is
called every time there is buffer space for a new packet. The xmit
handler is usually called a few hundred times from inside each call to
raw1394_loop_iterate().

"Blocking" is a simpler API that is not callback-driven; instead you
simply call raw1394_iso_xmit_write() each time you want to send a
packet. The blocking API does not provide the same performance
guarantees as the streaming API, but it may suffice for certain
applications.

I re-wrote input.c for both APIs - if you compile it as-is, it will
use the blocking API to send one packet each time something is read
from stdin. If you uncomment "#define STREAMING", it will instead use
the streaming API. (in this case it will send an unbroken stream of
packets, one per cycle)

Some notes to remember:

For the blocking API, you must pass NULL instead of a function pointer
as the handler for raw1394_iso_xmit_init(). Also, pass 0 as the value
for prebuffer_packets to raw1394_iso_xmit_start(); this instructs
raw1394 to start transmitting as soon as the first packet is
queued. (in streaming mode we usually pass a value greater than zero,
or the default of -1, which will delay the transmitter start until
after many packets have already been queued in the transmission
buffer. This helps to avoid buffer underflows early in transmission)

Also, if you are using the streaming API, it is expected that you will
either base your main loop around raw1394_loop_iterate(), or otherwise
call raw1394_loop_iterate() immediately when any activity is reported
on the raw1394 file descriptor. Since you also want to get input from
stdin, it is necessary to poll() the two file descriptors so you don't
block on one while ignoring the other.

Try the attached programs and let me know if you have any other
questions...

Regards,
Dan

--8t9RHnE3ZwKMSgU+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="input.c"

// satsend.c - (c) Travis Griggs 2003
// based on code (c) Maas Digital 2002
// GPL license version 2 or later

#include <libraw1394/raw1394.h>
#include <unistd.h>
#include <stdio.h>
#include <errno.h>
#include <string.h>
#include <stdlib.h>
#include <sys/poll.h>
#include <getopt.h>

/* for purposes of illustration, this program can use either the
   "blocking" write API (in which case it will send only one packet
   each time something is read from stdin), or the callback-driven
   "streaming" API (in which case it will send a constant stream of
   packets) */

/* uncomment this to use the streaming API */
/* #define STREAMING */

/* parameters */
static unsigned int card = 0;
static unsigned int n_channel = 63;
static unsigned int speed = 100;
static unsigned int packetSize = 50;

static raw1394handle_t handle;


#ifdef STREAMING

/* a packet handler is only necessary for the streaming API */

static char buffer[4096];
static int  nbytes;

static enum raw1394_iso_disposition sendHandler(raw1394handle_t handle,
                                                unsigned char *data,
                                                unsigned int *len,
                                                unsigned char *tag,
                                                unsigned char *sy,
                                                int cycle,
                                                unsigned int dropped) {
    *len = nbytes;
    memcpy(data, buffer, nbytes);
    *tag = 1;
    *sy = 0;

    if (dropped) fprintf(stderr, "Dropped packets!\n");

    return RAW1394_ISO_OK;
}

#endif

static void parse_args(int argc, char **argv) {
    static const struct option options[] = {
        {"card", 1, 0, 'c'},
        {"channel", 1, 0, 'n'},
        {"speed", 1, 0, 's'},
        {"packet", 1, 0, 'p'},
        { 0, 0, 0, 0}
    };

    int c, index;

    while ((c = getopt_long(argc, argv, "p:c:n:s:", options, &index)) != -1) {
        switch (c) {
        case 'c': card = atoi(optarg); break;
        case 'n': n_channel = atoi(optarg); break;
        case 's': speed = atoi(optarg); break;
        case 'p': packetSize = atoi(optarg); break;
        default: break;
        }
    }
}


int main(int argc, char **argv) {
    enum raw1394_iso_speed isoSpeed;
    int prebuffer;

    parse_args(argc, argv);

    if (n_channel > 63) {
        fprintf(stderr, "invalid channel (>63)\n");
        return -1;
    }

    if (speed != 100 && speed != 200 && speed != 400) {
        fprintf(stderr, "incorrect speed (!= 100, 200, 400)\n");
        return -1;
    }

    switch (speed) {
    case 100: isoSpeed = RAW1394_ISO_SPEED_100; break;
    case 200: isoSpeed = RAW1394_ISO_SPEED_200; break;
    case 400: isoSpeed = RAW1394_ISO_SPEED_400; break;
	    /* placate stupid compiler */
    default: isoSpeed = RAW1394_ISO_SPEED_100; break;
    }

    printf("input: card %u channel %u packetsize %u speed %u\n",
           card, n_channel, packetSize, speed);

    handle = raw1394_new_handle();
    if (!handle) {
            perror("raw1394_new_handle");
            return -1;
    }

    do {
            if (raw1394_get_port_info(handle, NULL, 0) < 0) {
		    perror("raw1394_get_port_info");
		    return -1;
            }
            raw1394_set_port(handle, card);
    } while (errno == ESTALE);

    if (errno) {
            perror("raw1394_set_port");
            return -1;
    }

    if (raw1394_iso_xmit_init(handle,
#ifdef STREAMING
			      sendHandler,
#else
			      NULL, /* handler must be NULL for the blocking API */
#endif
			      100,
			      packetSize,
			      n_channel,
			      isoSpeed,
			      -1)) {
            perror("raw1394_iso_xmit_init");
            return -1;
    }

#ifdef STREAMING
    prebuffer = -1;
#else
    /* if using the blocking API, don't pre-buffer any
       packets before starting the transmitter */
    prebuffer = 0;
#endif
    
    if (raw1394_iso_xmit_start(handle, -1, prebuffer)) {
            perror("raw1394_iso_xmit_start");
            return -1;
    }

    /* main loop */
    while (1) {
#ifdef STREAMING
	    /* with the streaming API we must poll both the raw1394
	       file descriptor and stdin, since either one could be
	       active at any time */
	       
	    struct pollfd pfd[2];

	    /* stdin */
	    pfd[0].fd = 0;
	    pfd[0].events = POLLIN;
	    pfd[0].revents = 0;

	    /* raw1394 */
	    pfd[1].fd = raw1394_get_fd(handle);
	    pfd[1].events = POLLIN;
	    pfd[1].revents = 0;

	    if(poll(pfd, 2, -1) == -1) {
		    perror("poll");
		    return -1;
	    }

	    if(pfd[0].revents & POLLIN) {
		    /* read from stdin */
		    nbytes = read(0, buffer, sizeof(buffer));

		    if(nbytes == 0) {
			    /* EOF */
			    return 1;
		    } else if(nbytes == -1) {
			    perror("read");
			    return -1;
		    } else if(nbytes > packetSize) {
			    fprintf(stderr, "exceeded maximum packet size\n");
			    return -1;
		    }

		    /* terminate with a zero byte instead of \n */
		    buffer[nbytes-1] = 0;
	    }

	    if(pfd[1].revents & POLLIN) {
		    /* raw1394 activity */
		    if (raw1394_loop_iterate(handle)) {
			    perror("raw1394_loop_iterate");
			    return -1;
		    }
	    }
#else
	    /* blocking API */
	    
	    char buffer[4096];
	    int  nbytes;
	    
	    /* read from stdin */
	    nbytes = read(0, buffer, sizeof(buffer));

	    if(nbytes == 0) {
		    /* EOF */
		    return 1;
	    } else if(nbytes == -1) {
		    perror("read");
		    return -1;
	    }  else if(nbytes > packetSize) {
		    fprintf(stderr, "exceeded maximum packet size (%u)\n", packetSize);
		    continue;
	    }

	    /* terminate with a zero byte instead of \n */
	    buffer[nbytes-1] = 0;

	    if(raw1394_iso_xmit_write(handle, buffer, nbytes, 1, 0)) {
		    perror("raw1394_iso_xmit_write");
		    return -1;
	    }

	    /* note: if you are doing anything else with the raw1394
	       handle (e.g. asynchronous reads or writes), then it
	       would be a very good idea to call raw1394_loop_iterate()
	       here. However, for this simple usage of raw1394 you
	       can get away without it... */
#endif
    }

    return 0;
}




--8t9RHnE3ZwKMSgU+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="output.c"


// satget.c - (c) Travis Griggs 2003
// based on code (c) Maas Digital 2002
// GPL license version 2 or later

#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <errno.h>
#include <unistd.h>
#include <assert.h>
#include <stdlib.h>
#include <string.h>
#include <getopt.h>

/* parameters */

static unsigned int card = 0;
static unsigned int n_channel = 63;
unsigned int packetSize = 50;

static enum raw1394_iso_disposition getHandler(raw1394handle_t handle,
                                               unsigned char *data,
                                               unsigned int len,
                                               unsigned char channel,
                                               unsigned char tag,
                                               unsigned char sy,
                                               unsigned int cycle,
                                               unsigned int dropped) {

	if(len > 0)
		printf("%u %u %u %s\n", channel, len, cycle, data);

    if (dropped) fprintf(stderr, "Dropped packets!\n");

    return RAW1394_ISO_OK;
}


static void parse_args(int argc, char **argv) {
    static const struct option options[] = {
        {"card", 1, 0, 'c'},
        {"channel", 1, 0, 'n'},
        {"packet", 1, 0, 'p'},
        { 0, 0, 0, 0}
    };

    int c, index;

    while ((c = getopt_long(argc, argv, "c:n:p:", options, &index)) != -1) {
        switch (c) {
        case 'c': card = atoi(optarg); break;
        case 'n': n_channel = atoi(optarg); break;
        case 'p': packetSize = atoi(optarg); break;
        default: break;
        }
    }
}

int main(int argc, char **argv) {
    raw1394handle_t handle;

    parse_args(argc, argv);

    if (n_channel > 63) {
        fprintf(stderr, "invalid channels (>63)\n");
        return -1;
    }

    printf("satget: card %u channel %u packetsize %u\n",
           card, n_channel, packetSize);
    handle = raw1394_new_handle();
    if (!handle) {
        perror("raw1394_new_handle");
        return -1;
    }

    do {
        if (raw1394_get_port_info(handle, NULL, 0) < 0) {
            perror("raw1394_get_port_info");
            return 1;
        }
        raw1394_set_port(handle, card);
    } while (errno == ESTALE);

    if (errno) {
        perror("raw1394_set_port");
        return 1;
    }

    if (raw1394_iso_recv_init(handle,
                              getHandler,
                              1024,
                              packetSize,
			      n_channel,
                              1)) /* note: set irq_interval to 1 so we
                                     get notified of each packet
                                     immediately (i.e. packet-per-buffer mode) */
    { 
	    perror("raw1394_iso_recv_init");
	    return 1;
    }

    if (raw1394_iso_recv_start(handle, -1, -1, -1)) {
        perror("raw1394_iso_recv_start");
        return 1;
    }

    while (1) {
        if (raw1394_loop_iterate(handle)) {
            perror("raw1394_loop_iterate");
            return 1;
        }
    }
    return 0;
}


--8t9RHnE3ZwKMSgU+--



