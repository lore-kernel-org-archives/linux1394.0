Subject: RE: [Coriander-devel] Coriander CVS Bugs
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <200411190705.iAJ74vfn007329@gaia.elec.ucl.ac.be>
References: <200411190705.iAJ74vfn007329@gaia.elec.ucl.ac.be>
Message-Id: <1100850639.982.109.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 18 23:56:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Jacob (Jack) Gryn" <jgryn@cs.yorku.ca>
Cc: coriander devel list <coriander-devel@lists.sourceforge.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Jacob, all,

On Fri, 2004-11-19 at 16:04, Jacob (Jack) Gryn wrote:
> I think you've nailed the prob.
> 
> I had coriander set to 10 DMA buffers.  When I lowered it down to 5, it
> started to work without crashing!  It explains why changing the frame rate
> has no effect on it crashing, 1600x1200 at 16bits uses 3.66MB per frame.
> 10 frames is about 36.6 megs.
> 
> 1280x960 at 16bpp uses about 2.34MB/frame, 10 frames is about 23.4 megs (I
> guess this limit must be somewhere between 23.4 and 36.6 megs)
> 
> The question now is: where does this DMA buffer limit come from?  Can it be
> extended?

The reason behind this '30ish MB' limit for the DMA buffer is unknown to
me, and IIRC nobody on the libdc or linux1394-devel lists had an answer
either...

Maybe someone has an idea now? :-)

Damien

> Jack
> 
> -----Original Message-----
> From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be] 
> Sent: Friday, November 19, 2004 1:51 AM
> To: Jacob (Jack) Gryn
> Subject: RE: [Coriander-devel] Coriander CVS Bugs
> 
> On Fri, 2004-11-19 at 15:35, Jacob (Jack) Gryn wrote:
> > The culprit appears to be at the following line in dc1394_capture.c
> > 
> >  
> > 
> >     /* tell the video1394 system that we want to listen to the given
> > channel */
> > 
> >     if (ioctl(camera->dma_fd, VIDEO1394_IOC_LISTEN_CHANNEL, &vmmap) <
> > 0)
> > 
> >  
> > 
> > at around line 280 (can't say exactly because of my fprintf lines
> > skews the line #s).
> > 
> >  
> > 
> > Any ideas?  Looks like a kernel call to me, so either a bad parameter
> > is passed to it, or there's a bug in the kernel (I'm hoping for the
> > first option).
> 
> Well, it seems you will have to check that parameters are sent correctly
> from coriander down to the function using the ioctl. If it's not a bad
> parameter I fear we have a kernel bug here.
> 
> Another thought: how many DMA buffers do you use? I suppose you have
> around 4 buffers, right? This king of bug could be triggered if the
> total ring buffer size exceeds 20M (60M on some systems). Since you have
> 3.6 MB/frame, this limit might be reached quickly...
> 
> > (note: the next fprintf after that line is after
> > vwait.channel=channel; I am assuming that the system won't crash by
> > setting simple variables, but let me know if you think this may be an
> > issue.)
> 
> No problem here I think.
> 
> Damien
> 
> > Jack
> > 
> >  
> > 
> > -----Original Message-----
> > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be] 
> > Sent: Friday, November 19, 2004 1:15 AM
> > To: Jacob (Jack) Gryn
> > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > 
> >  
> > 
> > On Fri, 2004-11-19 at 15:12, Jacob (Jack) Gryn wrote:
> > 
> > > Apparently, coriander does not crash this way in raw1394 mode, only
> > in
> > 
> > > video1394 mode.
> > 
> > > 
> > 
> > > I'll go searching inside 
> > 
> > > dc1394_dma_setup_capture in libdc, see what I can find.
> > 
> >  
> > 
> > OK.
> > 
> >  
> > 
> > > I don't have talkd setup either..  In any case, I'll play with this
> > a few
> > 
> > > more minutes before I'm out for the night.  
> > 
> > > 
> > 
> > > I'll let you know what I find in libdc
> > 
> >  
> > 
> > Oops. 00:39 for you... ;-)
> > 
> >  
> > 
> > Damien
> > 
> >  
> > 
> > > Jack
> > 
> > > 
> > 
> > > -----Original Message-----
> > 
> > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be] 
> > 
> > > Sent: Friday, November 19, 2004 12:39 AM
> > 
> > > To: Jacob (Jack) Gryn
> > 
> > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > 
> > > 
> > 
> > > On Fri, 2004-11-19 at 14:24, Jacob (Jack) Gryn wrote:
> > 
> > > > BTW..
> > 
> > > > 
> > 
> > > > If coriander crashes with the 'receive' being on, I need to reboot
> > the
> > 
> > > > computer, otherwise, reloading coriander and attempting to
> > 'receive' will
> > 
> > > > give me the following error message: "(dc1394_capture.c)
> > 
> > > > VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!"  (This happened when
> > testing
> > 
> > > the
> > 
> > > > 16 bit mode with ISO control being OFF)
> > 
> > > > 
> > 
> > > > Any idea as to how I can release this channel is coriander (or
> > libdc) has
> > 
> > > > crashed and locked it?
> > 
> > > 
> > 
> > > Reloading the modules might help, but it's not always possible. In
> > 
> > > general, such a fault indicates a low-level problem.
> > 
> > > 
> > 
> > > Damien
> > 
> > -- 
> > 
> >   _    Damien Douxchamps
> > 
> >  ('-   PhD Student / Research Assistant
> > 
> >  //\   Image Processing Group, Communications Lab, UCL, Belgium
> > 
> >  V_/_  http://www.tele.ucl.ac.be/view-people.php?id=46
> > 
> >  
-- 
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/view-people.php?id=46




