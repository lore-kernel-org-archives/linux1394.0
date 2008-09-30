Date: Tue, 30 Sep 2008 12:21:45 +0200
Subject: subject: bug-report: get no handle with libraw1394
Message-ID: <20080930102145.GA16635@till>
MIME-Version: 1.0
From: Olaf Till <olaf.till@uni-jena.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I am seeing the following problem with libraw1394:

the following program failes to get a handle, output is 'error' and an
errno of 14. BTW, 14 is EFAULT (bad address) on my system, which is
probably not suitable, as you will see in the next point.

------------------------------------------

#include <libraw1394/raw1394.h>
#include <libraw1394/csr.h>
#include <libraw1394/ieee1394.h>
#include <stdio.h>
#include <errno.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>

int
main (int argc, char **argv) {

	raw1394handle_t tmp_handle;

	errno = 0;
	tmp_handle = raw1394_new_handle();
	if (tmp_handle == NULL) {
		printf ("error\n");
		printf ("%i\n", errno);
		return(1);
	}
	printf ("%i\n", errno);
	raw1394_destroy_handle (tmp_handle);
	
}

------------------------------------------

-- using a debugger, the problem appears in 'main.c' of libraw1394,
   function 'init_rawdevice', where in the lines

        if (write(h->fd, &req, sizeof(req)) < 0) return -1;
        if (read(h->fd, &req, sizeof(req)) < 0) return -1;

the first line is successful, but the second line leads to a return
from the function (both times the function 'init_rawdevice' is
called; I also tested that errno gets value 14 in both calls).


-- libraw1394 version: 1.3.0 from tarball of linux1394.org, the same
   happens with version 1.2.1-2 from Debian package; can not compile
   version 2.0.0


-- Linux-kernel version: 2.6.18-6-amd64 (Debian stable)


-- from the kernel log:

Sep 30 09:55:10 olaf kernel: ieee1394: raw1394: /dev/raw1394 device initialized
Sep 30 09:56:16 olaf kernel: ieee1394: raw1394: /dev/raw1394 device initialized
Sep 30 09:56:23 olaf kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[193]  MMIO=[fb800000-fb8007ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
Sep 30 09:56:23 olaf kernel: video1394: Installed video1394 module
Sep 30 09:56:24 olaf kernel: eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)


-- device files (user is in groups 'disk' and 'video'):

olaf@olaf:~$ ls -l /dev/*1394*
crw-rw---- 1 root disk 171, 0 2008-09-30 09:56 /dev/raw1394

/dev/video1394:
total 0
crw-rw---- 1 root video 171, 16 2008-09-30 09:56 0
olaf@olaf:~$ 


-- ieee1394 chipset: not documented, integrated in an Asus 'A8V
   Deluxe' Motherboard


-- output of lspci:

00:00.0 Host bridge: VIA Technologies, Inc. K8T800Pro Host Bridge
00:00.1 Host bridge: VIA Technologies, Inc. K8T800Pro Host Bridge
00:00.2 Host bridge: VIA Technologies, Inc. K8T800Pro Host Bridge
00:00.3 Host bridge: VIA Technologies, Inc. K8T800Pro Host Bridge
00:00.4 Host bridge: VIA Technologies, Inc. K8T800Pro Host Bridge
00:00.7 Host bridge: VIA Technologies, Inc. K8T800Pro Host Bridge
00:01.0 PCI bridge: VIA Technologies, Inc. VT8237 PCI bridge [K8T800/K8T890 South]
00:07.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 80)
00:0a.0 Ethernet controller: Marvell Technology Group Ltd. 88E8001 Gigabit Ethernet Controller (rev 13)
00:0f.0 RAID bus controller: VIA Technologies, Inc. VIA VT6420 SATA RAID Controller (rev 80)
00:0f.1 IDE interface: VIA Technologies, Inc. VT82C586A/B/VT82C686/A/B/VT823x/A/C PIPC Bus Master IDE (rev 06)
00:10.0 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 81)
00:10.1 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 81)
00:10.2 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 81)
00:10.3 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 81)
00:10.4 USB Controller: VIA Technologies, Inc. USB 2.0 (rev 86)
00:11.0 ISA bridge: VIA Technologies, Inc. VT8237 ISA bridge [KT600/K8T800/K8T890 South]
00:11.5 Multimedia audio controller: VIA Technologies, Inc. VT8233/A/8235/8237 AC97 Audio Controller (rev 60)
00:11.6 Communication controller: VIA Technologies, Inc. AC'97 Modem Controller (rev 80)
00:18.0 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] HyperTransport Technology Configuration
00:18.1 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] Address Map
00:18.2 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] DRAM Controller
00:18.3 Host bridge: Advanced Micro Devices [AMD] K8 [Athlon64/Opteron] Miscellaneous Control
01:00.0 VGA compatible controller: ATI Technologies Inc RV350 AS [Radeon 9550]
01:00.1 Display controller: ATI Technologies Inc RV350 ?? [Radeon 9550] (Secondary)


Regards, Olaf



