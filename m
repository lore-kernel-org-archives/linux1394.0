From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: libraw1394: inconsistent data types
Message-Id: <20030828123228.6e5ef187.unrau@papillon.ru>
In-Reply-To: <3F4CFF5E.7060107@ict.tuwien.ac.at>
References: <3F4A2636.4040200@ict.tuwien.ac.at>
	<14336.1061878006@www47.gmx.net>
	<20030827195430.1d61d560.unrau@papillon.ru>
	<3F4CFF5E.7060107@ict.tuwien.ac.at>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 27 23:34:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> It seems I misinterpreted the purpose. I thought the main purpose was to 
> put a new image into a mapped area, maybe one mapped read-only. In that 
> case such function would be the only way to change the content of the 
> area (besides unmapping and mapping newly).
> 
> Does the copying really impose that serious performance problems? How 
> much did your performance improve after applying your patches? And what 
> does your application do?

I transfer image frames from custom CCD video camera. Application start
transfer frame one by one. On start transfer frame, CCD video camera write
frame to ARM-buffer on my Linux PC (Pentium-4 1.7GHz) with size of one
frame - 1MBytes and above.
Each frame divided on a numbers of asinchronous write transaction with 2 
KBytes data payload. Data transfer on maximum speed of my CCD camera - 20 
MBytes/s.


1. Before applying my patches speed was less than 10MBytes/s, with 100%
   CPU load. :(
   Test application simplify copying recieved data to buffer and do nothing more.
   On each write transaction to ARM address space called raw1394.c:arm_write()
   function (in raw1394.o module).
   It function do:
   1. Search ARM buffer (very fast if a number of ARM buffers is small) 
   2. Copying new data to ARM buffer (very fast).
   3. If notification_options ARM_WRITE is set then:
      - allocated pending request.
      - allacated and initialised buffer with arm_request, arm_response,
        arm_request_response and data buffer, and copying to it recieved
        data.
      - request pushed to the queue.
      When pending_request queue not empty wake up raw1394.c:raw1394_read()
      and:
      - copying request and data to user space.
      - removed pending_request from queue and free it.
      - return control to user space application, that in my case
        (and more other cases) copying data to self buffer, and call
        read() again.
      In my case recieved packets pushed to queue faster than poped from it,
      therefore pending_request queue size is up.
   Item 3 very strongly reduces performance.

2. After applying my patches speed was 20MBytes/s, with 25% system
   and ~0% user CPU load.
   Test application copying all frame from mmap-ed area to user space buffer
   at end of transfer frame, and do not used notification on each write
   transaction to ARM address space.

-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



