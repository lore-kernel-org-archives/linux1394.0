Subject: Re: get_shutter causing lock ups
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <200306261423.46156.Daniel.A.Christian@NASA.gov>
References: <200306261423.46156.Daniel.A.Christian@NASA.gov>
Message-Id: <1056699853.21595.75.camel@draco.tele.ucl.ac.be>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 27 07:14:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: linux1394-devel@lists.sourceforge.net

Hi Daniel,

Which program do you use for your tests? Did you try 'Coriander'? I have
tested coriander with a dozen different cameras and never had that 'same
value' problem...

Damien

On Thu, 2003-06-26 at 23:23, Dan Christian wrote:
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
> 
> Second, eventually the application will hang waiting for image capture.  
> Ctrl-C will cause a segmentation fault (even though the application 
> tries to trap it).  It never leaves a core, so I don't know where it 
> died.
> 
> At this point, I can no longer unload most of the 1394 drivers (raw1394 
> can still be unloaded).  They claim to still be in use, but the 
> application has exited.  I have to reboot to reset everything.
> 
> Is there something that breaks  reading parameters while doing DMA 
> multi-grabs?  If I don't try to read the parameters, then everything 
> runs fine.
> 
> Is there any way to get the drivers to unload after a application crash?
> 
> Thanks,
> -Dan Christian
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: INetU
> Attention Web Developers & Consultants: Become An INetU Hosting Partner.
> Refer Dedicated Servers. We Manage Them. You Get 10% Monthly Commission!
> INetU Dedicated Managed Hosting http://www.inetu.net/partner/index.php
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 





