Message-Id: <20021012.142913.74732872.ryutaroh@it.ss.titech.ac.jp>
Subject: Re: video1394: 160x120 resolution doesn't work.
From: ryutaroh@it.ss.titech.ac.jp
In-Reply-To: <1034209664.9718.25.camel@kino.dennedy.org>
References: <20021009.222237.74737796.ryutaroh@it.ss.titech.ac.jp>
	<1034209664.9718.25.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 11 22:28:02 2002
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

Thank you for your information.

Linux 2.4.19 + linux1394 rev 578 with almost standard kernel configuration
also works fine for me. But when I enable

Debug memory allocations
Memory mapped I/O debugging
Compile the kernel with frame pointers

kernel compilation options in "Kernel hacking" section, Video 1394 does
not work with 160x120 resolution.

I also verified that Linux 2.4.20pre10 without "Kernel hacking" options
works fine.

Dan, could you check at your spare time whether your Linux kernel with
above options works for you or not? I believe Video 1394 should also
work with above options.


Ryutaroh Matsumoto

From: Dan Dennedy <dan@dennedy.org>
Subject: Re: video1394: 160x120 resolution doesn't work.
Date: 09 Oct 2002 20:27:43 -0400

> > Is there anyone succeeding in capturing 160x120 images from a 1394
> > digital camera via the video1394 interface?
> 
> works for me. my info...
>  
> > Specifically, the following configuration doesn't work for me.
> > 
> > kernel version: 2.4.19 through 2.4.20pre10 (2.4.18 worked fine)
> 
> Just tested Marcello kernel 2.4.19 with its ieee1394 and with Subversion
> Rev 578.
> 
> > resolution: 160x120 (other resolutions work fine)
> > interface: video1394 (raw1394, i.e. /dev/raw1394 works fine)
> > library: libdc1394 0.9.0-2, libraw1394 0.9.0
> 
> Same here
> 
> > camera: iREZ StealthFire, OrangeMicro iBot
> 
> iBot
> 
> > 
> > Any comments are welcome. Thanks in advance.
> 
> 





