Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous
	resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4967B0E7.6090309@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
	<4965D58E.1050606@s5r6.in-berlin.de>
	<1231531501.3434.9.camel@localhost.localdomain>
	<4967B0E7.6090309@s5r6.in-berlin.de>
Date: Fri, 09 Jan 2009 13:42:15 -0800
Message-Id: <1231537335.3363.3.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2009-01-09 at 21:17 +0100, Stefan Richter wrote:
> David Moore wrote:
> > I will send some code to reproduce the crash shortly.
> 
> OK.  Yesterday I tested with a simple client which
>   - allocated an iso resource,
>   - waited to read the corresponding event,
>   - did a broadcast transaction,
>   - waited for the corresponding event,
>   - slept until ^C.
> 

The attached code will cause the crash for me pretty reliably after
about 5-6 runs.  This is with 2.6.28 test branch.

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <sys/ioctl.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>

#include "firewire-cdev.h"

static int
juju_await_response (int fd)
{
    union {
        struct {
            struct fw_cdev_event_response r;
            __u32 buffer;
        } response;
        struct fw_cdev_event_iso_resource resource;
    } u;
    int len;

    len = read (fd, &u, sizeof u);
    if (len < 0) {
        printf ("bad read: %m\n");
        return -1;
    }

    switch (u.resource.type) {
    case FW_CDEV_EVENT_RESPONSE:
        printf("Response: rcode %x length %x\n", u.response.r.rcode,
                u.response.r.length);
        return 1;
    case FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED:
    case FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED:
        printf("iso event %x: handle %d channel %d bandwidth %d\n",
                u.resource.type,
                u.resource.handle, u.resource.channel, u.resource.bandwidth);
        return 1;
    default:
        printf("Unhandled event %x\n", u.resource.type);
        break;
    }
    return 0;
}

static void
do_read (int fd, int generation, uint64_t offset)
{
    struct fw_cdev_send_request request = {
        .offset = offset,
        .length = 4,
        .tcode = TCODE_READ_QUADLET_REQUEST,
        .generation = generation,
    };

    int len = ioctl (fd, FW_CDEV_IOC_SEND_REQUEST, &request);
    if (len < 0) {
        printf ("Failed request ioctl: %m\n");
        return;
    }
    while (juju_await_response (fd) == 0);
}

static void
do_allocate (int fd)
{
    struct fw_cdev_allocate_iso_resource request = {
        .channels = 0xffffffffffffffffULL,
        .bandwidth = 0,
    };

    int len = ioctl (fd, FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE, &request);
    if (len < 0) {
        printf ("Failed allocate ioctl: %m\n");
        return;
    }
    while (juju_await_response (fd) == 0);
}

int
main (int argc, char ** argv)
{
    int fd = open("/dev/fw0", O_RDWR);
    if (fd < 0) {
        printf("Failed to open device\n");
        return -1;
    }

    struct fw_cdev_event_bus_reset reset;
    struct fw_cdev_get_info info = {
        .version = FW_CDEV_VERSION,
        .rom = 0,
        .rom_length = 0,
        .bus_reset = (uint64_t) &reset,
    };
    if (ioctl (fd, FW_CDEV_IOC_GET_INFO, &info) < 0) {
        printf ("Failed info ioctl: %m\n");
        goto done;
    }

    do_read (fd, reset.generation, 0xFFFFF0000400ULL);
    do_read (fd, reset.generation, 0xFFFFF0000404ULL);
    do_read (fd, reset.generation, 0xFFFFF0000408ULL);
    do_read (fd, reset.generation, 0xFFFFF000040cULL);
    do_read (fd, reset.generation, 0xFFFFF0000410ULL);
    do_read (fd, reset.generation, 0xFFFFF0000414ULL);
    do_read (fd, reset.generation, 0xFFFFF0000418ULL);
    do_allocate (fd);
    do_allocate (fd);

done:
    close (fd);
    return 0;
}





