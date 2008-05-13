Message-Id: <7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20080513152428.GA6427@redhat.com>
Mime-Version: 1.0 (Apple Message framework v919.2)
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
Date: Tue, 13 May 2008 09:00:20 -0700
References: <20080513152428.GA6427@redhat.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net


On May 13, 2008, at 8:24 AM, Jay Fenlason wrote:

> This patch adds support for a new ioctl and three new events that
> allow applications to allocate and free ISO channels and bandwidth on
> the IRM.  This is surprisingly difficult to do in userspace without
> this patch, because the bus resent event only contains the node id of
> the IRM, which is difficult to map to the /dev/fw* device that one
> must open in order to send requests to it.

Great!  Thanks for doing this.  I have been dreading the possibility  
that I might have to do it myself, knowing how complicated it would be  
-- and indeed, it sure looks complicated.

I'm glad you managed to include the automatic reallocation and free-on- 
close features.  That will be very handy.

I haven't read the code too carefully, but I did look at the API.  It  
mostly looks good.  I have a few minor comments:

1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a bitmask of  
acceptable channels instead of just the desired channel number.  The  
allocation will then pick any of those acceptable channels.  This will  
save userspace quite a bit of work.  It might be wise to include a  
second unused data field in the struct in case the number of channels  
is increased beyond 64 in a future release of the spec.

2.  A clarification:  What happens if an app allocates some bandwidth  
"free-on-close" and some other bandwidth "keep-allocated" --  If the  
app then frees a portion of the bandwidth, which is freed first, the  
"free-on-close" bandwidth or the "keep-allocated" bandwidth?

I'll study some more and let you know of anything else as it comes to  
mind.

Thanks again,

David



