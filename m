Message-ID: <4C1E1FD2.7040409@s5r6.in-berlin.de>
Date: Sun, 20 Jun 2010 16:04:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: libraw1394 bug: implementation not forward compatible
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

libraw1394's juju backend does the following:

	struct fw_cdev_get_info get_info;
	...
	get_info.version = FW_CDEV_VERSION;
	ioctl(fd, FW_CDEV_IOC_GET_INFO, &get_info);

FW_CDEV_VERSION is taken from #include <linux/firewire-cdev.h>.
This is bad:  If an old libraw1394 is compiled against a new kernel
header, libraw1394 will claim at runtime to support ABI features that
were not anticipated at the time of implementation of this libraw1394
version.

I will work around this by freezing FW_CDEV_VERSION in the kernel header
from now on.

Background:  There are effectively 3 firewire-cdev ABI version numbers
that are (or should be) independent of each other:
  - The version implemented by the client, visible as
    FW_CDEV_IOC_GET_INFO input parameter,
  - the version implemented by the running kernel, visible as
    FW_CDEV_IOC_GET_INFO output parameter,
  - the version of the kernel header file.

The latter may at most be used for preprocessor switches in client
source code.  If clients fill FW_CDEV_VERSION blindly as their
implementation level, the get_info.version ioctl input becomes worthless
for future kernels as a means to provide backwards compatibility with
old clients.

Now that libraw1394 is already broken that way, we need to leave
FW_CDEV_VERSION alone.  It is not actually required; switches like

	#ifdef FW_CDEV_IOC_someNewIoctl
or
	#ifdef FW_CDEV_EVENT_someNewEvent

works even better than #if FW_CDEV_VERSION >= someMagicVersion.

I will follow up with a kernel patch to freeze FW_CDEV_VERSION and a
libraw1394 patch to remove the offending usage of FW_CDEV_VERSION.  The
latter would mostly be meant to prevent that cdev client programmers
learn wrong things from looking at libraw1394's sources for guidance for
their own cdev programs.
-- 
Stefan Richter
-=====-==-=- -==- =-=--
http://arcgraph.de/sr/



