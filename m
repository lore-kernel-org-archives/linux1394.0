Subject: Re: get_shutter causing lock ups
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200306261423.46156.Daniel.A.Christian@NASA.gov>
References: <200306261423.46156.Daniel.A.Christian@NASA.gov>
Message-Id: <1056723064.17892.55.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 27 07:12:21 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Thu, 2003-06-26 at 17:23, Dan Christian wrote:
> I'm running into some problems using machine vision cameras with Linux 
> 2.4.21+ 1394 updates.
> 
> My application grabs multiple images from multiple cameras.  I'm trying 
> to capture the exposure information with each image: shutter and gain.
> 
> However, I'm running into two problems.  First, the gain and shutter 
> values that I get are exactly the same for all images and all cameras.  
> This is wrong.  There are different types of cameras and they should 
> not be reading the same thing.

I can not comment on this one as I only have one camera.

> Second, eventually the application will hang waiting for image capture.  

The root node is probably not cycle master capable, so isochronous
communications over 1394 is broken. In your program you can attempt to
detect that (camera is node 0 or highest node, depending upon kernel
version :-/) and then issue a bus reset and try again.

> Ctrl-C will cause a segmentation fault (even though the application 
> tries to trap it).  It never leaves a core, so I don't know where it 
> died.
> 
> At this point, I can no longer unload most of the 1394 drivers (raw1394 
> can still be unloaded).  They claim to still be in use, but the 
> application has exited.  I have to reboot to reset everything.

Are you using video1394 (dma capture)? If so, does dmesg indicate that
the kernel has oopsed? I am seeing some video1394 oopses here that I
need to be able to better reproduce and try to debug.

> Is there something that breaks  reading parameters while doing DMA 
> multi-grabs?  If I don't try to read the parameters, then everything 
> runs fine.

Hmm

> Is there any way to get the drivers to unload after a application crash?

The drivers are not affected by application crashes. The kernel must be
crashing.






