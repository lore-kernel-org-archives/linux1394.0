From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <343094429.20031127000231@php-site.de>
Subject: Re: asynchronous read and notification
Message-ID: <4730.1069916459@www4.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 26 23:02:01 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>, Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Matthias, 
 
> Actually,  I  meant  to  switch  the  DMA buffer. Today, I tried these 
> functions  and  I  realized,  that  the  function raw1394_arm_register 
> forces the driver to allocate the buffer memory in kernel space. After 
> this  I  tried  to  get the buffer via arm_get_buf --> It didn't work. 
> What  does  that mean? I called this function and and the return value 
> was  0  but  the buffer wasn't filled. I assume my raw1394.o isn't the 
> right one ( mine is the last for 2.4). Does somebody know, what I have 
> to do to make the current cvs trunk kernel_2.4.22 compatible?+ 
 
I'll try to publish the patch to make the 2.4 branch feature compatible to
the 2.6 branch soon. 
2.4 branch is feature frozen. You can try to convince Ben Collins (and
others who are responsible) to add 
the required patches to the 2.4 branch too. 
I think you can also find the patch for get/set_arm_buf here in the mailing
list archive in november or 
october also for the 2.4 branch, I posted it here. 
 
> I have got a proposal for the ARM: 
> As  I read the arm_get_buf copies the buffer from kernel space to user 
> space.  Isn't  there  any  possibility to map user space to the kernel 
> space?  That  means  the  address  of a user buffer "A" allocated with 
> malloc()  has  to  be  given  to  the raw1394 driver and it fills this 
> buffer. So, you have to switch this buffer. At least you have to use 2 
> buffers  to  do a secure buffer switching. Ok, as far as I know it's a 
> completely   different  philosophy  but  it  would  fasten  the  whole 
> procedure because we save a memcpy(). 
 
I don't know. Feel free to send patches. 
 
> > Until you have it working I'd suggest not to use any extra threads. 
>  
> That works perfectly ;) 
 
Ok. If you use multiple threads, either use different handles in each
thread, or use mutexes to make sure the 
handle isn't used in both threads at once (that's what I do). 
 
Bye 
Alex 
 

-- 
HoHoHo! Seid Ihr auch alle schön brav gewesen?

GMX Weihnachts-Special: Die 1. Adresse für Weihnachts-
männer und -frauen! http://www.gmx.net/de/cgi/specialmail

+++ GMX - die erste Adresse für Mail, Message, More! +++




