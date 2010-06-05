Date: Sat, 5 Jun 2010 14:14:46 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: low latency abilities of the firewire drivers; where to use GFP_NOIO
	allocations?
Message-ID: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

conversations on ffado-user and #ffado reminded me that we still need to

 a) migrate isochronous I/O away from tasklets,

 b) audit all of the GFP_KERNEL allocations in core-cdev.c and beneath
    it for whether they may occur in latency sensitive paths that should
    rather use GFP_NOIO.  Perhaps take also file->f_flags & O_NONBLOCK
    into account in decisions between GFP_KERNEL and GFP_NOIO.

I may be on a wrong track though with the O_NONBLOCK flack;  perhaps it
is semantically wrong to use O_NONBLOCK as "fail allocations if they
would require swap activity".  Besides, O_NONBLOCK checks won't be very
useful in case of libraw1394 based applications.  Here is what
libraw1394/raw1394.h tells its users:

/**
 * raw1394_get_fd - get the communication file descriptor
 * @handle: libraw1394 handle
 *
 * This can be used for select()/poll() calls if you wait on other fds or can be
 * integrated into another event loop (e.g. from a GUI application framework).
 * It can also be used to set/remove the O_NONBLOCK flag using fcntl() to modify
 * the blocking behaviour in raw1394_loop_iterate().  It must not be used for
 * anything else.
 *
 * Returns: the fd used for communication with the raw1394 kernel module or -1
 * on failure (sets errno).
 **/
int raw1394_get_fd(raw1394handle_t handle);

Currently, the juju backend to raw1394_get_fd() returns its epoll_fd,
whereas actual I/O uses an ioctl_fd (async) or iso.fd (isochronous).

On the other hand, maybe there is more that can be done in libraw1394
itself.  It typically provides two APIs for most I/O related
functionality:  Synchronous and asynchronous.  IMO a GFP_KERNEL in the
context of a synchronous libraw1394 does not really matter;  after all
the client agreed to be blocked by libraw1394 until after the bus and
remote node did their parts of the work.  Asynchronous API calls on the
other hand probably come with a GFP_NOIO-like expectation.

Here is a complete list of explicit GFP_KERNEL allocations in
core-cdev.c:
  - in the open() method,
  - in the bus reset event submitter
    (that's not client process context, hence can IMO stay)
  - in the ioctl() method, particularly in case of
      - the outbound transaction type ioctls
          - FW_CDEV_IOC_SEND_REQUEST,
          - FW_CDEV_IOC_SEND_BROADCAST_REQUEST,
          - FW_CDEV_IOC_SEND_STREAM_PACKET,
      - the address range and config ROM descriptor allocators
          - FW_CDEV_IOC_ALLOCATE,
          - FW_CDEV_IOC_ADD_DESCRIPTOR,
      - the iso channel and bandwidth (de)allocators
          - FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE,
          - FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE,
          - FW_CDEV_IOC_DEALLOCATE_ISO_RESOURCE_ONCE.

A random selection of easy to spot explicit GFP_KERNEL allocations in
underlying code:
  - The isochronous I/O context allocation ioctl
    FW_CDEV_IOC_CREATE_ISO_CONTEXT has GFP_KERNEL allocations in the
    ohci controller driver code, ohci_allocate_iso_context().
  - The isochronous I/O buffer allocation, i.e. the mmap() method,
    performs GFP_KERNEL allocations in fw_iso_buffer_init().

FW_CDEV_IOC_START_ISO, FW_CDEV_IOC_QUEUE_ISO, and FW_CDEV_IOC_STOP_ISO
are *not* among GFP_KERNEL-using ioctls.

So,
 1. do we need GFP_NOIO as an option in allocation-like paths,
    including open() and mmap()?
 2. Do we need GFP_NOIO as an option, or even always on, in the "send
    request" and maybe "deallocate iso resource" ioctls?
-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/



