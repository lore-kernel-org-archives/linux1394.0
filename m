Subject: Re: Firewire webcam to v4l output
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1073664738.28854.55.camel@kino.dennedy.org>
References: <200418174332.551360@pcms>
	 <1073664738.28854.55.camel@kino.dennedy.org>
Message-Id: <1073665346.28855.65.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  9 08:23:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michel Scherhage <techlab@dhd4all.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-01-09 at 11:12, Dan Dennedy wrote:
> On Thu, 2004-01-08 at 11:43, Michel Scherhage wrote:
> > I know there is a way to use the vloopback device to create v4l
> > output. However this is to indirect and I am unable to get this
> > to work. 
> 
> Are you using the CVS version? I highly recommend so. I have made many
> changes since the last release that improves it. If you are unable to
> make this work, then you would be hard pressed coding a kernel module to
> do this. It is too bad kernel 2.6 does not have a stock V4L2 loopback
> module.  
> 

I just realized this response made the assumption that you know about
and have tried the dc1394_vloopback utility already in libdc1394. When I
say "my CVS version" I am referring to the libdc1394 CVS. 

Also regarding directness... It is extremely direct as it supports mmap
DMA from the camera via video1394, and it supports mmap through
vloopback. Sure, you could possibly get away with one less memory copy
and less context switches as a direct kernel module, but it is
nonetheless very efficient as it is. The one place where it does a copy
allows me to reformat the memory or resample the image to greater
accomodate the V4L consuming application's request. And these are things
that are not supposed to be done in the kernel space, thus making
vloopback such a wonderful thing.





