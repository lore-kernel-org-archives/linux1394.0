From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: libraw1394: inconsistent data types
Message-Id: <20030827195430.1d61d560.unrau@papillon.ru>
In-Reply-To: <14336.1061878006@www47.gmx.net>
References: <3F4A2636.4040200@ict.tuwien.ac.at>
	<14336.1061878006@www47.gmx.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 27 06:59:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> > a.neundorf-work@gmx.net wrote: 
> > > Very nice :-)  
> > >   
> > > Btw. could you please also have a look at the patches from Alexander 
> > Unrau ? 
> .... 
> > 4) Maybe we should split the patch into two parts: I think the  
> > set_buf/get_buf is much less invasive and could easily applied. The  
> > memory mapping stuff might require a bit more discussion. 
> >  
> > Since I have no commit access to libraw1394, I could only commit the  
> > kernel part. Therefore this should be done by somebody else. But  
> > concerning the get_buf/set_buf stuff, I would support applying it (after  
> > the patch was adapted to use the write system call like the other  
> > libraw1394 functions do). For the mmap stuff I must take a closer look  
> > at the code. 
> >  
> > Manfred 
>  
> Yes, personally I only applied the set_buf() function to my sources, since
> this is 
> the one missing most IMO. There is no other simple user-space way to set the
> 
> contents of an arm area. I didn't test the mmap() functions. 

I completely agree with that above.

In current version raw1394/libraw1394 at data transfer from the 1394-device
to Linux-programm through ARM-buffer (asinchronous write transaction)
the data are copied 3 times.
 - First time the data are copied from the receiving buffer (DMA) to ARM-buffer
   when the packet from 1394-bus is received.
 - Second time the data are copied from ARM-buffer to libraw1394-buffer when
   read() is called from raw1394_loop_iterate().
 - Third time the application should copy the data from libraw1394-buffer to
   the another buffer in the overloaded arm_tag_handler().

Transmission of the big data blocks is divided into many parts, each of which
is no more 2 kilobyte, and each of which passes all three stages. Therefore
performace of such transmission is very bad.

At first I have written raw1394_arm_set_buf/raw1394_arm_get_buf functions.
raw1394_arm_set_buf/raw1394_arm_get_buf allow to avoid the third copying and
often context switchings User to Kernel and back.

Then I began to write mmap code to avoid the second copying and
superfluous allocation of the big piece of memory.

But here I have collided two problems:
1. mmap() system call is already used for isochronous transmission.
2. Addressing inside the device of the 1394-bus 48 bit, and mmap()
   system call receive offset type as off_t.
   (on most 32-bit processors off_t equal __int32).

Therefore I had to write self, not beautiful code. :)
It code work on 2.4.19 kernel, but compiled wich errors on 2.4.18 kernel
because I use do_mmap()/do_munmap() kernel functions, and do_munmap() call
different on it kernels. :(
On other kernels I did not test.

May be it is necessary make the separate (raw1394-fruendly) library,
for example libarm1394?

-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



