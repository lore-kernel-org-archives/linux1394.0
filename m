From: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
MIME-Version: 1.0
References: <4330.1100882212@www2.gmx.net>
Subject: RE: [Coriander-devel] Coriander CVS Bugs
Message-ID: <6714.1100882809@www2.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 19 08:47:01 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
Cc: jgryn@cs.yorku.ca, d.douxchamps@tele.ucl.ac.be, coriander-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Hello,

don't be surprised. The message came from Martin I just was the 
repeater ;)
Actually, I there is just one real solution for this problem. You
will have to memcpy your memory space from the "real"  DMA-buffer
to an operating system administrated buffer. Obviously you would lose
performance. Since your buffers are so small, I don't think that's
your problem. I assume your PC's have more than 64MBytes of RAM.

best regards
Matthias


> Hi,
> 
> There is no obvious reason for this behaviour regarding the code.
> I think it's just limited by computers main memory space. How
> much memory is available in this specific machine? There are
> some problems when you try to use swap space for scatte/gather DMA.
> Mostly linux takes care of it, but there may be a problem some times,
> so you will go for sure if you only use half of the main memory for
> SG-DMA transfer.
> 
> just my 2 cents
> Martin :)
> 
> > Meanwhile, maybe we should find out exactly what this limit is and limit
> > the
> > # of DMA buffers to be allocated to just under that limit (it would need
> > to
> > change at different resolutions and bpp levels).  This should hopefully
> > prevent crashes.
> > 
> > Jack
> > 
> > -----Original Message-----
> > From: coriander-devel-admin@lists.sourceforge.net
> > [mailto:coriander-devel-admin@lists.sourceforge.net] On Behalf Of Damien
> > Douxchamps
> > Sent: Friday, November 19, 2004 2:51 AM
> > To: Jacob (Jack) Gryn
> > Cc: coriander devel list; linux 1394 development list
> > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > 
> > Hi Jacob, all,
> > 
> > On Fri, 2004-11-19 at 16:04, Jacob (Jack) Gryn wrote:
> > > I think you've nailed the prob.
> > > 
> > > I had coriander set to 10 DMA buffers.  When I lowered it down to 5,
> it
> > > started to work without crashing!  It explains why changing the frame
> > rate
> > > has no effect on it crashing, 1600x1200 at 16bits uses 3.66MB per
> frame.
> > > 10 frames is about 36.6 megs.
> > > 
> > > 1280x960 at 16bpp uses about 2.34MB/frame, 10 frames is about 23.4
> megs
> > (I
> > > guess this limit must be somewhere between 23.4 and 36.6 megs)
> > > 
> > > The question now is: where does this DMA buffer limit come from?  Can
> it
> > be
> > > extended?
> > 
> > The reason behind this '30ish MB' limit for the DMA buffer is unknown to
> > me, and IIRC nobody on the libdc or linux1394-devel lists had an answer
> > either...
> > 
> > Maybe someone has an idea now? :-)
> > 
> > Damien
> > 
> > > Jack
> > > 
> > > -----Original Message-----
> > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be] 
> > > Sent: Friday, November 19, 2004 1:51 AM
> > > To: Jacob (Jack) Gryn
> > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > > 
> > > On Fri, 2004-11-19 at 15:35, Jacob (Jack) Gryn wrote:
> > > > The culprit appears to be at the following line in dc1394_capture.c
> > > > 
> > > >  
> > > > 
> > > >     /* tell the video1394 system that we want to listen to the given
> > > > channel */
> > > > 
> > > >     if (ioctl(camera->dma_fd, VIDEO1394_IOC_LISTEN_CHANNEL, &vmmap)
> <
> > > > 0)
> > > > 
> > > >  
> > > > 
> > > > at around line 280 (can't say exactly because of my fprintf lines
> > > > skews the line #s).
> > > > 
> > > >  
> > > > 
> > > > Any ideas?  Looks like a kernel call to me, so either a bad
> parameter
> > > > is passed to it, or there's a bug in the kernel (I'm hoping for the
> > > > first option).
> > > 
> > > Well, it seems you will have to check that parameters are sent
> correctly
> > > from coriander down to the function using the ioctl. If it's not a bad
> > > parameter I fear we have a kernel bug here.
> > > 
> > > Another thought: how many DMA buffers do you use? I suppose you have
> > > around 4 buffers, right? This king of bug could be triggered if the
> > > total ring buffer size exceeds 20M (60M on some systems). Since you
> have
> > > 3.6 MB/frame, this limit might be reached quickly...
> > > 
> > > > (note: the next fprintf after that line is after
> > > > vwait.channel=channel; I am assuming that the system won't crash by
> > > > setting simple variables, but let me know if you think this may be
> an
> > > > issue.)
> > > 
> > > No problem here I think.
> > > 
> > > Damien
> > > 
> > > > Jack
> > > > 
> > > >  
> > > > 
> > > > -----Original Message-----
> > > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be] 
> > > > Sent: Friday, November 19, 2004 1:15 AM
> > > > To: Jacob (Jack) Gryn
> > > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > > > 
> > > >  
> > > > 
> > > > On Fri, 2004-11-19 at 15:12, Jacob (Jack) Gryn wrote:
> > > > 
> > > > > Apparently, coriander does not crash this way in raw1394 mode,
> only
> > > > in
> > > > 
> > > > > video1394 mode.
> > > > 
> > > > > 
> > > > 
> > > > > I'll go searching inside 
> > > > 
> > > > > dc1394_dma_setup_capture in libdc, see what I can find.
> > > > 
> > > >  
> > > > 
> > > > OK.
> > > > 
> > > >  
> > > > 
> > > > > I don't have talkd setup either..  In any case, I'll play with
> this
> > > > a few
> > > > 
> > > > > more minutes before I'm out for the night.  
> > > > 
> > > > > 
> > > > 
> > > > > I'll let you know what I find in libdc
> > > > 
> > > >  
> > > > 
> > > > Oops. 00:39 for you... ;-)
> > > > 
> > > >  
> > > > 
> > > > Damien
> > > > 
> > > >  
> > > > 
> > > > > Jack
> > > > 
> > > > > 
> > > > 
> > > > > -----Original Message-----
> > > > 
> > > > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be] 
> > > > 
> > > > > Sent: Friday, November 19, 2004 12:39 AM
> > > > 
> > > > > To: Jacob (Jack) Gryn
> > > > 
> > > > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > > > 
> > > > > 
> > > > 
> > > > > On Fri, 2004-11-19 at 14:24, Jacob (Jack) Gryn wrote:
> > > > 
> > > > > > BTW..
> > > > 
> > > > > > 
> > > > 
> > > > > > If coriander crashes with the 'receive' being on, I need to
> reboot
> > > > the
> > > > 
> > > > > > computer, otherwise, reloading coriander and attempting to
> > > > 'receive' will
> > > > 
> > > > > > give me the following error message: "(dc1394_capture.c)
> > > > 
> > > > > > VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!"  (This happened when
> > > > testing
> > > > 
> > > > > the
> > > > 
> > > > > > 16 bit mode with ISO control being OFF)
> > > > 
> > > > > > 
> > > > 
> > > > > > Any idea as to how I can release this channel is coriander (or
> > > > libdc) has
> > > > 
> > > > > > crashed and locked it?
> > > > 
> > > > > 
> > > > 
> > > > > Reloading the modules might help, but it's not always possible. In
> > > > 
> > > > > general, such a fault indicates a low-level problem.
> > > > 
> > > > > 
> > > > 
> > > > > Damien
> > > > 
> > > > -- 
> > > > 
> > > >   _    Damien Douxchamps
> > > > 
> > > >  ('-   PhD Student / Research Assistant
> > > > 
> > > >  //\   Image Processing Group, Communications Lab, UCL, Belgium
> > > > 
> > > >  V_/_  http://www.tele.ucl.ac.be/view-people.php?id=46
> > > > 
> > > >  
> > -- 
> >   _    Damien Douxchamps
> >  ('-   PhD Student / Research Assistant
> >  //\   Image Processing Group, Communications Lab, UCL, Belgium
> >  V_/_  http://www.tele.ucl.ac.be/view-people.php?id=46
> > 
> > 
> > 
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: InterSystems CACHE
> > FREE OODBMS DOWNLOAD - A multidimensional database that combines
> > robust object and relational technologies, making it a perfect match
> > for Java, C++,COM, XML, ODBC and JDBC. www.intersystems.com/match8
> > _______________________________________________
> > Coriander-devel mailing list
> > Coriander-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/coriander-devel
> > 
> > 
> > 
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: InterSystems CACHE
> > FREE OODBMS DOWNLOAD - A multidimensional database that combines
> > robust object and relational technologies, making it a perfect match
> > for Java, C++,COM, XML, ODBC and JDBC. www.intersystems.com/match8
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: InterSystems CACHE
> FREE OODBMS DOWNLOAD - A multidimensional database that combines
> robust object and relational technologies, making it a perfect match
> for Java, C++,COM, XML, ODBC and JDBC. www.intersystems.com/match8
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 



