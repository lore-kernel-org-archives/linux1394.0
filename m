Subject: Re: Hamamatsu ORCA Firewire Camera doesn't work (coriander v0.32)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200305221542.26957.michael.born@stud.uni-hannover.de>
References: <200305221542.26957.michael.born@stud.uni-hannover.de>
Message-Id: <1053701134.2157.47.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 23 07:47:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Born <michael.born@stud.uni-hannover.de>
Cc: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-05-22 at 09:42, Michael Born wrote:
> Hi listmembers,
> 
> I could not get my new camera working with coriander. Does anybody have this 
> camera up and running under Linux?
> 
> Here are some infos coriander gives.
> 
> Name: HAMAMATSU C4742-95-12NRG v1.0
> 
> When I start ISO:
> 
> ERROR: ISO not properly restarted. Trying again after 1 second
> ERROR: Can't start ISO, giving up...

strange, this camera is not responding to the camera isochronous (iso)
communications control commands, or it erroneously reports the iso
status. The specific error messages suggest only the latter because the
camera command to start iso is not failing. Try the
libdc1394/examples/dc1394_multiview program or grab_gray_image.
These two programs tell the camera to start iso transmission, but do not
check the status like Coriander does. If it works, then you need to
locate the relevant lines in Coriander's tool.c source code that check
the status and comment them out. Then, inform the manufacturer of the
problem because Coriander will likely not change its code just to work
around this one faulty camera.

> Invalid framerate. Updating to nearest: 15 fps
> 
> I also can force coriander to crash when swiching the Format (Services -> 
> receive).
> Can I send some debug info (how to get?) to somebody?

I occassionally see crashes here too, but I have not the time and energy
to look into them at the moment. In the meantime, while just trying to
get the camera to work, do not switch.





