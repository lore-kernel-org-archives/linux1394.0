From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: libraw1394: inconsistent data types
Message-Id: <20030828164452.76d9eda5.unrau@papillon.ru>
In-Reply-To: <3F4DCBE8.9090108@ict.tuwien.ac.at>
References: <3F4A2636.4040200@ict.tuwien.ac.at>
	<14336.1061878006@www47.gmx.net>
	<20030827195430.1d61d560.unrau@papillon.ru>
	<3F4CFF5E.7060107@ict.tuwien.ac.at>
	<20030828123228.6e5ef187.unrau@papillon.ru>
	<3F4DCBE8.9090108@ict.tuwien.ac.at>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 28 03:48:09 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> > 2. After applying my patches speed was 20MBytes/s, with 25% system
> >    and ~0% user CPU load.
> >    Test application copying all frame from mmap-ed area to user space buffer
> >    at end of transfer frame, and do not used notification on each write
> >    transaction to ARM address space.
> 
> There is one thing, I do not understand in your scenario: If you do not 
> use a notification, how do you know, when a frame is finished and can be 
> copied from the mmapped area?

Reality in my test application I allocate two ARM buffers, for example:
for 1MByte frame size first buffer have size 1M without 2K and second buffer
have size 2K. It second buffer use notification.

> And furthermore: Since the ARM code copies each arriving packet 
> autonomously to the buffer, how can you ensure, that you copy the frame 
> before the first few bytes were overwritten by the next frame?

Device beginning Transfer next frame on command from my test application.

> If you use the "traditional" approach with the notification, each packet 
> is queued and you can be sure, that you will get every packet. But in 
> the "buffer" approach you might loose some data.

It`s my problems.
My real (not test) exchange protocol used FCP for control device and
getting it status (therefore I use only one ARM buffer on all frame size).
If asinchronous transaction error occured at time of transfer frame the
rest of frame not transfered and error status sending via FCP.
 

-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



