Date: Sun, 2 Oct 2011 12:50:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 3.1
Message-ID: <20111002125048.0fbe8d21@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux 3.1 is due to be released later this month; it is currently
available as release candidate 8.  Among the usual small corrections and
improvements, the following changes to the IEEE 1394 kernel drivers were
released:

Documentation:
  - Some introductory documentation to the <linux/firewire-cdev.h> API was
    added in Documentation/ABI/stable/firewire-cdev.  Inline documentation
    in the API header file was improved.
  - Added documentation of the firewire-core and firewire-sbp2 sysfs ABIs
    in Documentation/ABI/stable/sysfs-bus-firewire.

<linux/firewire-cdev.h> API corrections:
  - The error return in case of an unknown ioctl number no has errno set
    to ENOTTY instead of EINVAL.  Also fixed in kernel 3.0.1.
  - The first FW_CDEV_IOC_GET_INFO ioctl is clarified to start reception of
    bus reset events; earlier bus reset events are discarded.  This ensures
    events with well-defined closure value under all circumstances.  Also
    fixed in kernel 3.0.1.
  - Fixed an issue with 32 bit userland drivers on top of 64 bit kernel,
    resulting in FW_CDEV_IOC_GET_INFO failing with EFAULT. libraw1394 and
    libdc1394 were not affected by this issue.

firewire-core:
  - Fixed "giving up on config rom" failures in detection of some older
    Panasonic based camcorders, e.g. Panasonic AG-EZ30 and NV-DX110,
    Grundig Scenos DLC 2000.
    (The fix addresses transaction failures to these camcorders which had
    more severe effect on the current driver stack than on the linux1394
    drivers of kernel 2.6.36 and older.  While basic DV capture without
    AV/C control works with these camcorders now, more work at the
    userland library is necessary for full interoperability.  This has
    been discussed on linux1394-devel but not yet finalized.)

firewire-ohci:
  - Continuing the optimization work that was released in kernel 3.0,
    CPU utilization during packet queueing was reduced further, benefiting
    all higherlevel 1394 kernel drivers and userland drivers.
  - Fix I/O and PM suspend with O2Micro PCIe FireWire controllers by
    blacklisting MSI on them.  Also to be fixed in kernel 3.0.5.
  - A fix in the core kernel's memory management addresses firewire-ohci
    startup failures with kernels that were configured for a maximum number
    of CPUs of something else than a power of two.  This was a regression
    since kernel 2.6.38.  Also fixed in kernel 3.0.3.

firewire-sbp2:
  - Fix panic when the module was unloaded while a management transaction
    was still pending, e.g. login.  This was a regression since kernel 3.0.

As long as the kernel.org services are still down, source code and
tarballs are available at the following locations:

Linux kernel:
    git:
	git://github.com/torvalds/linux
    gitweb:
	https://github.com/torvalds/linux
    tarballs:
	https://github.com/torvalds/linux/downloads

IEEE 1394 kernel subsystem:
    git:
	git://git.user.in-berlin.de/s5r6/linux1394.git

IEEE 1394 base libraries:
    git:
	git://git.user.in-berlin.de/s5r6/libraw1394.git
	git://git.user.in-berlin.de/s5r6/libiec61883.git
    gitweb:
	https://redmine.user.in-berlin.de/projects/libraw1394/repository
	https://redmine.user.in-berlin.de/projects/libiec61883/repository
    tarballs:
	https://redmine.user.in-berlin.de/projects/libraw1394/files
	https://redmine.user.in-berlin.de/projects/libiec61883/files

Enjoy,
-- 
Stefan Richter
-=====-==-== =-=- ---=-
http://arcgraph.de/sr/



