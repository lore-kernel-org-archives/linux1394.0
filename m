Message-ID: <3F4DCBE8.9090108@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394: inconsistent data types
References: <3F4A2636.4040200@ict.tuwien.ac.at>	<14336.1061878006@www47.gmx.net>	<20030827195430.1d61d560.unrau@papillon.ru>	<3F4CFF5E.7060107@ict.tuwien.ac.at> <20030828123228.6e5ef187.unrau@papillon.ru>
In-Reply-To: <20030828123228.6e5ef187.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 28 02:35:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Unrau Alexander wrote:

> I transfer image frames from custom CCD video camera. Application start
> transfer frame one by one. On start transfer frame, CCD video camera write
> frame to ARM-buffer on my Linux PC (Pentium-4 1.7GHz) with size of one
> frame - 1MBytes and above.
> Each frame divided on a numbers of asinchronous write transaction with 2 
> KBytes data payload. Data transfer on maximum speed of my CCD camera - 20 
> MBytes/s.
> 
> 
> 1. Before applying my patches speed was less than 10MBytes/s, with 100%
>    CPU load. :(

OK. 100% CPU load is not good ;-)

> 2. After applying my patches speed was 20MBytes/s, with 25% system
>    and ~0% user CPU load.
>    Test application copying all frame from mmap-ed area to user space buffer
>    at end of transfer frame, and do not used notification on each write
>    transaction to ARM address space.

There is one thing, I do not understand in your scenario: If you do not 
use a notification, how do you know, when a frame is finished and can be 
copied from the mmapped area?
And furthermore: Since the ARM code copies each arriving packet 
autonomously to the buffer, how can you ensure, that you copy the frame 
before the first few bytes were overwritten by the next frame?
If you use the "traditional" approach with the notification, each packet 
is queued and you can be sure, that you will get every packet. But in 
the "buffer" approach you might loose some data.

Manfred




