Message-ID: <3F463754.7020500@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Using libraw1394 with multi-threaded app
References: <46C6A213F79E1D4DA73AB018C2CF615813D1E5@deatcsstrmsx03.wins.fb.sony.de>
In-Reply-To: <46C6A213F79E1D4DA73AB018C2CF615813D1E5@deatcsstrmsx03.wins.fb.sony.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 14:25:10 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Tiedemann, Stephen wrote:
> I'm using libraw1394 with a heavily multi-threaded 
> application and found hints on this reflector that
> libraw139 is not thread safe (i.e. it was suggested
> to use multiple raw1394 handles, one per thread).

This is still true.

> In the source code I found that calls into the 
> driver make use of a raw1394_request struct that is
> allocated as part of the raw139 handle, thus clearly
> prohibiting calls from different threads. However,
> as the raw1394_request struct is used in the kernel 
> only during the call, local allocation in function
> scope eliminates the problem. A patch for this is
> attached.

This patch (which has been commited to svn meanwhile) is a good thing, 
but still does not make libraw1394 thread safe. It is thread safe for 
all functions that only write something to /dev/raw1394. But the 
functions reading from /dev/raw1394 can cause problems, for instance 
raw1394_loop_iterate and all functions calling it implicitly 
(raw1394_read, raw1394_write,...).
If two threads read data from some nodes on the bus (e.g. by calling 
raw1394_read) using the same handle, you cannot guarantee that each 
thread gets the correct response to its request.

Therefore the message stays: Use each handle only within one thread 
(unless you really know, what you are doing)!

Manfred




