Subject: Re: get_shutter causing lock ups
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200306271003.24156.Daniel.A.Christian@NASA.gov>
References: <200306271003.24156.Daniel.A.Christian@NASA.gov>
Message-Id: <1056929350.17319.10.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 29 16:31:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Fri, 2003-06-27 at 13:03, Dan Christian wrote:
> First, the crashes seem to have nothing with get_shutter.  I commented 
> that out and I still get crashes.  It doesn't happen the first time the 
> program is running.  Of course, get_shutter and get_gain were still 
> getting bogus info.
> 
> Could I be shutting down the video transmission wrong?  For each camera, 

That is when I am seeing an oops--on stopping capture.

> I do:
> 	dc1394_stop_iso_transmission (camInfo[ii].adapter, cameras[ii].node);

Stopping iso should not matter, normally I do not stop iso.

> 	dc1394_dma_unlisten (camInfo[ii].adapter, &cameras[ii]);

I suspect this call because it calls video with an UNLISTEN IOCTL.

> 	dc1394_dma_release_camera (camInfo[ii].adapter, &cameras[ii]);

This just releases libdc1394 stuff. The only thing it does with
video1394 is to close it, and your ksymoops (as well as mine) show that
it is crashing inside the ioctl handler.

> 
> Yes, there is an oops (trace below).  I'm running 2.4.21 on a dual 
> Athlon with 962 plus the root node patch.  It's tainted by the Nvidia 
> driver.

I have been seeing it on multiple single processor machines.

Reviewing the video1394.c source, video1394_ioctl(), ctx is the most
dangerously used pointer. I wonder if it is possible that the video1394
file descriptor closes before the unlisten completes?





