From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <343094429.20031127000231@php-site.de>
Subject: Re: asynchronous read and notification
In-Reply-To: <8580.1069830395@www18.gmx.net>
References: <461010823.20031125201316@php-site.de>
 <8580.1069830395@www18.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 26 15:03:03 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Alexander,

Thanks again.

>> Do  you know how raw1394_arm_register behaves if I reregister a new
>> buffer to the same address space? I assume it should unlink the old
>> one  from the driver and the new one is now used for this space -->
>> buffer switching.
=20
> What  do you mean with "reregister" ? raw1394_arm_register() doesn't
> assign "buffers", it basically only registers address areas.

Actually,  I  meant  to  switch  the  DMA buffer. Today, I tried these
functions  and  I  realized,  that  the  function raw1394_arm_register
forces the driver to allocate the buffer memory in kernel space. After
this  I  tried  to  get the buffer via arm_get_buf --> It didn't work.
What  does  that mean? I called this function and and the return value
was  0  but  the buffer wasn't filled. I assume my raw1394.o isn't the
right one ( mine is the last for 2.4). Does somebody know, what I have
to do to make the current cvs trunk kernel_2.4.22 compatible?

I have got a proposal for the ARM:
As  I read the arm_get_buf copies the buffer from kernel space to user
space.  Isn't  there  any  possibility to map user space to the kernel
space?  That  means  the  address  of a user buffer "A" allocated with
malloc()  has  to  be  given  to  the raw1394 driver and it fills this
buffer. So, you have to switch this buffer. At least you have to use 2
buffers  to  do a secure buffer switching. Ok, as far as I know it's a
completely   different  philosophy  but  it  would  fasten  the  whole
procedure because we save a memcpy().

Currently,  I  copy  every block to my user space buffer ;) It's a bit
weird but it works.

>> Yes,  I  did.  Am  I  right to call raw1394_iterate_loop in a posix
>> thread? Normally, this should work (I'll try it tomorrow)

> Until you have it working I'd suggest not to use any extra threads.

That works perfectly ;)

cheers
Matthias H=E4nel





