Message-ID: <4902F90B.4030309@s5r6.in-berlin.de>
Date: Sat, 25 Oct 2008 12:46:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 11824] raw1394: possible deadlock if accessed by
	multithreaded app
References: <bug-11824-4803@http.bugzilla.kernel.org/>
	<4902F41E.5070306@s5r6.in-berlin.de>
In-Reply-To: <4902F41E.5070306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugme-daemon@bugzilla.kernel.org

I wrote:
> (It is possible to comment simultaneously on the list and in bugzilla by 
> replying with Cc: bugme-daemon@bugzilla.kernel.org and keeping [Bug 
> 11823] in the subject.)

[Bug 11824] of course.

> So far my ideas of a fix are:
> 
>   - Use mutex_trylock() in raw1394_mmap() [and possibly --- but not
>     necessarily --- anywhere else where fi->state_mutex is taken],
>     and exit with -EAGAIN if the mutex cannot be acquired.  A
>     simultaneous raw1394_ioctl() would then become unstuck as soon
>     as mmap() finished as failed.

Similarly, mutex_trylock() could be used in dv1394_mmap() to fix bug 
11823.  It would change previous behavior, but I suspect the effect of 
that change is irrelevant in practice.

>   - Same effect as replacing all mutex_lock() by mutex_trylock():
>     Access the state variables by atomic cmpxchg().  Every code site
>     which needs to change the state or has a critical region during
>     whose execution the state must not be changed will thus ensure
>     exclusive control over the state or will fail with -EAGAIN.

The effect of this would actually be like using mutex_trylock() 
everywhere /and/ using two different mutexes for write() on one hand and 
mmap() and ioctl() on the other hand.
-- 
Stefan Richter
-=====-==--- =-=- ==--=
http://arcgraph.de/sr/



