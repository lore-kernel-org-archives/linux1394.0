Message-ID: <4A8905F9.4010806@s5r6.in-berlin.de>
Date: Mon, 17 Aug 2009 09:25:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
In-Reply-To: <B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote on 2009-08-05:
> Further to this:
> 
>> In addition, I am not seeing handle_lost_device() being called.
>>
>> One of the events that I am seeing returned from epoll is event #24. I
>> have not been able to figure out what that is, but I wonder if it is
>> supposed to be EPOLLHUP (which should be events = 16) -- but that
>> there is some sort of problem between the kernel and userspace for  
>> this.
> 
> I believe that this is a bug in libraw1394-2.0.4
> 
> When firewire-cdev detects that the device is stale, it returns
> 
> EPOLLHUP | EPOLLERR
> 
> for the event, not EPOLLHUP
> 
> as a result, libraw1394-2.0.4 is not detecting the case of the device  
> file(s) going away after a bus reset.

You are right.  However, it's also possible that the events bitmask 
contains EPOLLHUP | EPOLLERR | EPOLLIN | EPOLLRDNORM.

Maybe we should change the check to
	if (events & EPOLLHUP)
		return handle_lost_device(fwhandle, i);

Also, shouldn't we handle all remaining pending events from this device 
first before we close it?

> The following patch fixes this, and also appears to solve the original  
> problem that I asked about.

I wanted to test it with a few libraw1394 based programs... but haven't 
yet.  Stay tuned. :-/

> I still don't see how handle->mode.fw.ioctl_fd is fixed up, but at  
> least the parts of the stack I am using now work after a device removal.

Right, it's a bug.  The old code which used the local node's fd in these 
places was already wrong in this regard, but my change which introduced 
the ioctl_fd (so that libraw1394 is able to work with device type 
dependent file permissions policies) made it worse in the case of buses 
with more than two accessible nodes.

It seems that handle_lost_device() should switch to a new ioctl_fd when 
necessary.  And as an optimization, the local node's device file, if 
accessible, should be preferred as ioctl_fd.

I'll attempt to fix it.

> The change to "struct epoll_event ep[32] = {};" makes the compiler  
> zero out the array which makes debugging easier.

Do we need that in release code?  Even in the debugging case, ep[]'s 
contents can and should be looked at in the light of epoll_wait's return 
code.

> Signed-off-by: B.J. Buchalter <bj@mhlabs.com>
> 
> diff --exclude CVS --exclude .git -uNr libraw1394-2.0.4/src/fw.c  
> libraw1394-2.0.4.modified/src/fw.c
> --- libraw1394-2.0.4/src/fw.c	2009-06-09 00:24:19.000000000 -0400
> +++ libraw1394-2.0.4.modified/src/fw.c	2009-07-29 10:26:52.000000000  
> -0400
> @@ -262,7 +262,7 @@
> 	int i;
> 
> 	i = device - fwhandle->devices;
> -	if (events == EPOLLHUP)
> +	if (events == (EPOLLHUP|EPOLLERR) )
> 		return handle_lost_device(fwhandle, i);
> 
> 	len = read(fwhandle->devices[i].fd,
> @@ -395,7 +395,7 @@
> {
> 	int i, count, retval = 0;
> 	struct epoll_closure *closure;
> -	struct epoll_event ep[32];
> +	struct epoll_event ep[32] = {};
> 
> 	count = epoll_wait(handle->mode.fw->epoll_fd, ep, ARRAY_LENGTH(ep),  
> -1);
> 	if (count < 0)

BTW, diff's option -p a.k.a. --show-c-function makes nice diffs for 
review on mailinglists.
-- 
Stefan Richter
-=====-==--= =--- =---=
http://arcgraph.de/sr/



