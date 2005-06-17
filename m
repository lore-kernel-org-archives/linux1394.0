Subject: Re: IEEE1394: Video1394 and ohci driver
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <s2b2dc71.046@EMAIL>
References: <s2b2dc71.046@EMAIL>
Message-Id: <1119026615.6762.36.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 17 09:44:57 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Prashant M Alange <alangemp@myw.ltindia.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2005-06-17 at 14:21 +0530, Prashant M Alange wrote:
> Hi,
> 
> One of my project includes providing ieee1394 support for embedded
> product.
> 
> This 1394 subsytem would be used for video application to capture
> images from firewire devices.
> 
> This involves  TI TSB12LV32IPZ controller and TSB41AB3IPSP PHY. 
> 
> I got the patch for gpl2lynx driver and config-rom version from
> linux1394 site. I am hoping that this gp2lynx driver would work
> directly without any problem but I have following doubts... 
> 
>  
> 
> 1) Has anyone used this gp2lynx driver and experienced any problem?
> 
>      Most probably it would be ARM processor.


It is being used on an x86 based (little endian, MMU) embedded system
over the ISA bus and on a ColdFire based (big endian, no MMU) embedded
system.


> 
>  
> 
> 2) My idea of implementing this is to use
> 
>         video1394.o
> 
>         ieee1394.o
> 
>         gpl2lynx.o  
> 
>    above drivers and an application that communicates to video1394
> driver to capture the data from firewire device.
> 
>    But I came across a FAQ on that says video1394 driver works only
> with ohci driver. I do not understand the relation between the
> video1394  
> 
>    and ohci driver. My understanding is the video driver would use the
> functionalities offered by ieee1394 driver and so video driver is
> isolated 
> 
>    from the hardware driver. 
> 
>    Can anybody tell me as to why this driver is dependent on ohci
> driver? If so then how can I achieve my purpose of video application
> with  
> 
>    gpl2lynx driver?


The gp2lynx driver only implements the rawiso API.  I believe that
video1394 sets up OHCI DMA contexts directly rather than using a generic
API.  It should be noted that the rawiso API in the gp2lynx driver is
not fully (aside from the asynchronous streams) as it was not a priority
for the project I was working on at the time.  Isochronous transmit was
never tested as that support hardware required was not implemented on
the devices I was developing for.

Using the GP2-Lynx chip for video will tax the CPU tremendously.  The
GP2-Lynx chip does not have any real DMA capabilities thus each packet
will generate an interrupt.  A single iso stream will generate 8000
interrupts per second on top of any interrupts from asynchronous
traffic.  Also, be aware that interrupt handlers in the Linux1394
subsystem are not exactly lightweight.  There is a fairly significant
amount of work that needs to be done in 125us before the next interrupt
comes in.

As can be read in the comments at the top of the gp2lynx.c file, the
GP2-Lynx chip has a number issues that can reduce it reliability.




> 
>  
> 
> 3) How to test this iee1394 subsytem on embedded product during
> development?

If you're looking for kernel messages, particularly catching kernel
panics, then I suggest a simple UART for just the kernel messages.  For
interactive use, I suggest a telnet session over ethernet.

> 
>  
> 
> Since I am new to ieee1394, it would be very helpful for me to go
> ahead if you can shed some light on this.

A few closing notes:

The data sheet for the GP2-Lynx has a few errors and last I check with
TI (over a year ago), they did not have an errata or updated versions of
the data sheet that fix the errors.  Some of those documentation errors
should be noted in gp2lynx.c.

The GP2-Lynx chip can be setup to address and byte swapping depending on
how the data lines are connected to the CPU and whether a couple of
control lines are tied high or low.  I tried to cover what I believed to
be the 4 most common (plausible) ways of wiring the chip and let the
developer choose one of those options at configuration time.  I believe
that it is possible to connect the GP2-Lynx is such a way that is not
supported by those configuration options.  If your setup is just such a
case, you will need to modify gp2lynx.c to support your setup.


> 
>  
> 
> Thanks in advance.
> 
> Prashant
> 
> 
-- 
Steve Kinneberg





