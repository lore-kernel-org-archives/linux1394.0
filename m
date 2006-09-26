Subject: Re: video1394/raw1394 flakiness
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20060926112051.R314@sgi.com>
References: <20060926112051.R314@sgi.com>
Date: Tue, 26 Sep 2006 19:23:17 -0400
Message-Id: <1159312997.2341.7.camel@virgo.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brent Casavant <bcasavan@sgi.com>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net, coriander-devel@lists.sourceforge.net

libdc1394 and coriander have been changing rapidly recently.

Could you try running the example programs that come with libdc1394
instead of coriander?  That will eliminate 1 of 3 possible culprits.

Regards,

David

On Tue, 2006-09-26 at 11:48 -0500, Brent Casavant wrote:
> Hello,
> 
> I'm wondering if I could get some current thoughts/opinions on the
> current state of video1394/raw1394 and IIDC digital cameras.
> 
> I've recently been attempting to get an iRez StealthFire camera
> working under recent kernels (SuSE SLES 10 or SuSE Linux 10.1,
> both 2.6.16 + SuSE's assortment of patches), on IA64 and i386
> respectively.  I've attempted to use both the latest libdc and
> coriander (the version 2 series), and the older stable (version 1
> series) versions of each of these.
> 
> I've succeeded in each case, but with some very frustrating steps
> to make things work.  As best I've been able to tell, the steps
> I need to go through to get higher-resolution (640x480) video at
> a good framerate (30fps) is the following:
> 
> 	1. Unload the video1394, raw1394, and ohci1394 modules.
> 	   It is not necessary to unload the ieee1394 module.
> 	2. Power cycle the camera.
> 	3. Load the ohci1394 and video1394 modules, but *NOT*
> 	   the video1394 driver.
> 	4. Start up coriander, and begin video input using
> 	   raw1394 at the lowest available resolution and framerate.
> 	5. Stop video input, but leave coriander running.
> 	6. Load the video1394 driver.
> 	7. Switch coriander to use video1394 instead of raw1394.
> 	8. Switch coriander to a higher resolution and framerate,
> 	   and begin video capture.  Sometimes these need to be
> 	   done as seperate steps (resolution and framerate that is).
> 
> If I don't follow the above recipe, coriander and libdc report
> that they cannot allocate the necessary ISO bandwidth, and it also
> struggles with beginning and ending ISO transmission.  In any event,
> the end result is that receptions results in 0.0 fps of input --
> not all that useful. :)
> 
> If the camera stops working at some point (e.g. I power cycle it),
> then I need to go back to step 1 again.  Also note that it's
> absolutely critical in step 3 to not load the video1394 driver.
> If it is loaded then the symptoms are absolutely identical to not
> performing any of the above steps.
> 
> My guess from the necessary steps is that first of all there is
> something critical reset on the 1394 controller when ohci1394 is
> unloaded and reloaded (the reset procedure doesn't work unless I
> do this).  There also seems to be an interaction beteween raw1394
> and video1394, such that accessing the camera using raw1394 without
> video1394 being present clears some sort of bad state, which allows
> video1394 to work correctly later.
> 
> If it matters, the 1394 controller is an SIIG FireWire 800 M-64
> (seperate but identical controllers used in both the IA64 and i386
> machines -- ruling out a bad individual controller).  The connection
> to the camera is via a 1394a cable, with a 9-pin to 6-pin adapter
> at the 1394b port on the controller.  I did, at one point, add
> the "ieee1394: support for slow links or slow 1394b phy ports"
> patch (Linus git commit 647dcb5fae0ebb5da1272ed2773df0d3f152c303)
> from Ben Collins thinking that link speed might be part of the
> problem, however this had no perceptible effect.
> 
> I'd appreciate any thoughts you have on this.
> 
> Thank you,
> Brent Casavant
> 




