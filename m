Message-Id: <B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
From: B.J. Buchalter <bj@mhlabs.com>
In-Reply-To: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: [PATCH 1/1] Re: Problem on bus topology change in
	2.6.30/juju/libraw1394 on PPC
Date: Wed, 5 Aug 2009 15:09:24 -0400
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

====
Looks Like I managed to send this to myself rather than the list;  
sorry about that.
====


Further to this:

> In addition, I am not seeing handle_lost_device() being called.
>
> One of the events that I am seeing returned from epoll is event #24. I
> have not been able to figure out what that is, but I wonder if it is
> supposed to be EPOLLHUP (which should be events = 16) -- but that
> there is some sort of problem between the kernel and userspace for  
> this.

I believe that this is a bug in libraw1394-2.0.4

When firewire-cdev detects that the device is stale, it returns

EPOLLHUP | EPOLLERR

for the event, not EPOLLHUP

as a result, libraw1394-2.0.4 is not detecting the case of the device  
file(s) going away after a bus reset.

The following patch fixes this, and also appears to solve the original  
problem that I asked about.

I still don't see how handle->mode.fw.ioctl_fd is fixed up, but at  
least the parts of the stack I am using now work after a device removal.

The change to "struct epoll_event ep[32] = {};" makes the compiler  
zero out the array which makes debugging easier.

Signed-off-by: B.J. Buchalter <bj@mhlabs.com>

diff --exclude CVS --exclude .git -uNr libraw1394-2.0.4/src/fw.c  
libraw1394-2.0.4.modified/src/fw.c
--- libraw1394-2.0.4/src/fw.c	2009-06-09 00:24:19.000000000 -0400
+++ libraw1394-2.0.4.modified/src/fw.c	2009-07-29 10:26:52.000000000  
-0400
@@ -262,7 +262,7 @@
	int i;

	i = device - fwhandle->devices;
-	if (events == EPOLLHUP)
+	if (events == (EPOLLHUP|EPOLLERR) )
		return handle_lost_device(fwhandle, i);

	len = read(fwhandle->devices[i].fd,
@@ -395,7 +395,7 @@
{
	int i, count, retval = 0;
	struct epoll_closure *closure;
-	struct epoll_event ep[32];
+	struct epoll_event ep[32] = {};

	count = epoll_wait(handle->mode.fw->epoll_fd, ep, ARRAY_LENGTH(ep),  
-1);
	if (count < 0)





