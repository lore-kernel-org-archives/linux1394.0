From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
Message-ID: <20031110084341.GA31235@localhost>
References: <3FAD22F8.9080102@wldelft.nl> <1068353224.18076.101.camel@kino.dennedy.org> <3FAEA0C1.5070106@cs.tu-berlin.de> <3FAEA98B.5080704@wldelft.nl>
Mime-Version: 1.0
In-Reply-To: <3FAEA98B.5080704@wldelft.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 00:44:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Irv Elshoff (Irv.Elshoff@wldelft.nl):

> obelix wrote:
> 
> >>>   
> >>>
> >is your power supply sufficient for all these devices ??
> 
> Yes, there is sufficient power for all devices.  I've got hubs to spread 
> the load and 8-40 VDC power supplies to feed it, and an OHCI with 
> sufficient receive contexts.
> 
> The issue is bandwidth requests for triggered cameras. 
> 

IMHO it should be sufficient to set the frame rate of the camera to 1.875 FPS 
or 3.75 FPS and then set the external trigger.

It does not matter whether the linux drivers allocate the bandwidth because the 
only real difference would be that you would get an error from a function call 
instead of corrupted images. 

( I agree that an error from a function call would be preferable ). 


 -Arne
 



