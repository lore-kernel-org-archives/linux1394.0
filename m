Subject: Simple keyboard send app is looping...
From: Mike Anderson <mike@ThePTRGroup.com>
Reply-To: mike@ThePTRGroup.com
Content-Type: multipart/mixed; boundary="=-OBa5ULsdWY0zckiH/nO3"
Message-Id: <1043186820.2346.27.camel@defiant>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 14:08:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-OBa5ULsdWY0zckiH/nO3
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Greetings!

  Well, I'm trying to write a simple "send what I typed at the keyboard"
application to send ISO data across the 1394 link to another computer. 
I used Travis's satget/satsend code as a model (thanks Travis!).  When I
type my message and hit return, I get thousands of messages delivered to
the other side.  On the plus side, the channel, length and message are
all correct.  On the minus side, I was hoping that I'd only get one
message -- not thousands.  Also, the cycle number is increasing.  So, I
must be missing something in the setup sequence, or not clearing a
packet serviced bit or something.  Can someone who knows what the heck
they're doing with ISO take a look at this code and clue me into what's
missing?  Once I can fix it, we can put it in the collection of example
code for 1394.

TIA,

Mike

-- 
=======================================================
       T h e   P T R   G r o u p,   I n c.
=======================================================
       Embedded, Real-Time Solutions and Training

Mike Anderson             mailto:mike@ThePTRGroup.com
Chief Scientist           http://www.ThePTRGroup.com
C: (703) 585-9384         V: (703) 430-3748
=======================================================
"Software development is like making a baby...
 You can't make a baby in one month by impregnating
 nine women.  Some things just take time."


--=-OBa5ULsdWY0zckiH/nO3
Content-Disposition: attachment; filename=input.c
Content-Type: text/x-c; name=input.c; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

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
#include "sat.h"

/* parameters */
static unsigned int card = 0;
static unsigned int n_channel = 63;
static unsigned int speed = 100;
unsigned int bytesXmted = 0;
unsigned int packetSize = 50;

raw1394handle_t handle;

char buffer[4096];
int  nbytes;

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
    int i;
    enum raw1394_iso_speed isoSpeed;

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
                                  sendHandler,
                                  2048,
                                  packetSize,
                                  n_channel,
                                  isoSpeed,
                                  -1)) {
            perror("raw1394_iso_xmit_init");
            return -1;
        }
   

    /* do the xmit_start as a separate step from init */
        if (raw1394_iso_xmit_start(handle, -1, 0)) {
            perror("raw1394_iso_xmit_start");
            return -1;
        }

    /* main loop */
    while (1) {
	
	nbytes = read(0, buffer, sizeof(buffer));
        if (raw1394_loop_iterate(handle)) {
               perror("raw1394_loop_iterate");
               return -1;
        }
    }

    return 0;
}




--=-OBa5ULsdWY0zckiH/nO3
Content-Disposition: attachment; filename=output.c
Content-Type: text/x-c; name=output.c; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit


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
#include "sat.h"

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

     if (len > 0)
       printf("%d %d %d %s", channel, len, cycle, data);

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
                              -1)) {
        perror("raw1394_iso_recv_init");
        return 1;
    }

    if (raw1394_iso_recv_start(handle, -1, -1, 0)) {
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


--=-OBa5ULsdWY0zckiH/nO3--




