From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: multiple threads, multiple iso streams, multiple handles...
Message-ID: <20030616211747.B23296@morpheus>
References: <18006.1055771912@www63.gmx.net>
Mime-Version: 1.0
In-Reply-To: <18006.1055771912@www63.gmx.net>; from a.neundorf-work@gmx.net on Mon, Jun 16, 2003 at 03:58:32PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 18:18:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

> 1. I want to receive multiple (maybe 3 or 4) iso streams. I'd like
> to use the new raw iso api. Should I create a new handle for each
> stream and then receive via this handle ? Or do I have to use the
> raw1394_iso_multichannel_recv_init() function ?

Both will work. You can either open multiple handles or use one handle
in multi-channel mode. I suggest trying multiple handles first, since
multi-channel mode imposes some extra restrictions
(e.g. packet-per-buffer mode is not available, and the latency will be
higher).

> 2. I have to call raw1394 functions from different
> threads. Currently I have one handle and use pthread mutexes to
> ensure that I always call only one raw1394 function at a
> time. Would it be a better (?) way to create a new handle for each
> new thread and when calling a function, check in which thread I am
> running and use the associated handle ?

It is not necessary to serialize all calls into raw1394. However you
must serialize all calls on the same handle.

Keep in mind that rawiso transmission and reception is
callback-based. Your xmit/recv handler is called from within
raw1394_loop_iterate() (usually many times for each call to
loop_iterate()).

There are two ways to set up your program:

One way is to perform all raw1394 operations in a single thread, and
use select() or poll() on the file descriptors for all the handles,
then call raw1394_loop_iterate() on any active descriptors.

The other way is to have one thread per handle, and block each thread
in raw1394_loop_iterate(). 

I would pick whichever way is easiest to integrate into your
program. They are equivalent from raw1394's point of view. 

> 3. I had a look at the code of raw1394_new_handle(). This function opens a 
> device and does some (minor) communication via this fd. So I guess 
> raw1394_handle_new() might consume some time, so that I shouldn't call it to
> often in time critical sections. Are these assumptions correct ? 

Correct. Do not call iso_xmit/recv_init() in time-critical sections
either. The best approach is to allocate all the handles you need, and
call iso_xmit/recv_init() on all of them, and THEN call
iso_xmit/recv_start() on each one to begin the
transfer. iso_xmit/recv_start() are fast functions.

Regards,
Dan



