Date: Sat, 11 Jun 2011 13:27:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: remove superfluous posted write flushes
Message-ID: <20110611132752.722cef7f@stein>
In-Reply-To: <4DECA5FE.7010803@ladisch.de>
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
	<4DBA6B9F.4090807@ladisch.de> <4DBE5E64.4060004@ladisch.de>
	<98F446A1-21F4-467F-BD7B-15C1E794C358@mhlabs.com>
	<4DD0BFC2.1060601@ladisch.de> <20110602142814.70656678@stein>
	<4DECA5FE.7010803@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 06 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > Side note on context_stop:
> >=20
> > I checked the behaviour of a few cards on my AMD RS780 based PC.  The t=
wo
> > AT context stops in bus_reset_tasklet basically always finish at i =3D 0
> > since these contexts were idle most of the time in my tests.  (I didn't=
 set
> > up a busy AT test case.)
[...]

> The AT case matters because bus_reset_tasklet() calls context_stop()
> with interrupts disabled.
>=20
> If there are packets queued (and if the controller doesn't 'forget' to
> flush them), some wait is likely to be needed.  The core runs out of
> transaction labels after 64 queue entries, so the flushing should never
> take a long time.
>=20
> Hmmm, a MMIO read by the CPU takes about 1 =C2=B5s, so if we assume that
> memory accesses by a PCI device are just as slow, that would be about
> 2 =C2=B5s per packet.  Make that faster if the controller does good
> prefetching and writes are posted, or slower if the descriptors are
> read one word at a time.
>=20
> These speculations, completely untroubled by any evidence, suggest doing
> about fifty iterations with udelay(1) before resorting to mdelay().

With a printk after context_top's for loop, I ran the following naive
test many times on several controllers.  The two context_stop within
bus_reset_tasklet always exited with i =3D 0.

Maybe it takes a kernelmode transmitter to catch an AT context still being
busy when bus_reset_tasklet runs.

#include <fcntl.h>
#include <linux/firewire-cdev.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

static void cooked_ioctl(int fd, int req, void *arg, const char *name)
{
	if (ioctl(fd, req, arg) < 0) {
		fprintf(stderr, "Failed %s ioctl: %m\n", name);
		exit(1);
	}
}

int main(int argc, char **argv)
{
	if (argc !=3D 2) {
		fprintf(stderr, "Usage: %s /dev/fw[0-n]*\n", argv[0]);
		exit(1);
	}

	int fd =3D open(argv[1], O_RDWR);
	if (fd < 0) {
		fprintf(stderr, "Failed to open %s: %m\n", argv[0]);
		exit(1);
	}

	struct fw_cdev_event_bus_reset reset;
	struct fw_cdev_get_info info =3D {
		.bus_reset	=3D (unsigned long)&reset,
	};
	cooked_ioctl(fd, FW_CDEV_IOC_GET_INFO, &info, "info");
	if (reset.node_id !=3D reset.local_node_id) {
		fprintf(stderr, "Not a local node\n");
		exit(1);
	}

	char buf[512];
	sprintf(buf, "lspci -nns $(basename $(dirname $(readlink /sys/bus/firewire=
/devices/$(basename %s))))", argv[1]);
	system(buf);

	struct fw_cdev_send_request req =3D {
		.tcode		=3D TCODE_WRITE_BLOCK_REQUEST,
		.length		=3D sizeof buf,
		.offset		=3D 0xffffffffa000ULL,
		.data		=3D (unsigned long)buf,
		.generation	=3D reset.generation,
	};
	int i;
	for (i =3D 0; i < 60; i++)
		cooked_ioctl(fd, FW_CDEV_IOC_SEND_BROADCAST_REQUEST, &req, "broadcast wri=
te");

	struct fw_cdev_initiate_bus_reset ibr =3D {
		.type		=3D FW_CDEV_SHORT_RESET,
	};
	cooked_ioctl(fd, FW_CDEV_IOC_INITIATE_BUS_RESET, &ibr, "reset bus");

	return 0;
}

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D=3D- -=3D-=3D=3D
http://arcgraph.de/sr/



