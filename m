Subject: RE: [Coriander-devel] Coriander CVS Bugs
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <200411191642.iAJGg3Er017221@gaia.elec.ucl.ac.be>
References: <200411191642.iAJGg3Er017221@gaia.elec.ucl.ac.be>
Message-Id: <1101017689.981.76.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 20 22:38:07 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: coriander devel list <coriander-devel@lists.sourceforge.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Sat, 2004-11-20 at 01:39, Jacob (Jack) Gryn wrote:
> It's definitely not an issue with memory.  There are 2 GIGs of RAM on that
> machine; I can test it on another one of the machines in the lab with 4 o=
r 8
> gigs of ram, if someone feels it to be necessary, but I think we should be
> looking elsewhere (maybe kernel limitation?).

Same problem for me. I have tried on a number of machines with a lot or
RAM and the limit is still there.

Damien

> Jack
>=20
> -----Original Message-----
> From: "Matthias H=E4nel" [mailto:t-stop@gmx.net]=20
> Sent: November 19, 2004 11:37 AM
> To: Jacob (Jack) Gryn
> Cc: d.douxchamps@tele.ucl.ac.be; coriander-devel@lists.sourceforge.net;
> linux1394-devel@lists.sourceforge.net
> Subject: RE: [Coriander-devel] Coriander CVS Bugs
>=20
> Hi,
>=20
> There is no obvious reason for this behaviour regarding the code.
> I think it's just limited by computers main memory space. How
> much memory is available in this specific machine? There are
> some problems when you try to use swap space for scatte/gather DMA.
> Mostly linux takes care of it, but there may be a problem some times,
> so you will go for sure if you only use half of the main memory for
> SG-DMA transfer.
>=20
> just my 2 cents
> Martin :)
>=20
> > Meanwhile, maybe we should find out exactly what this limit is and limit
> > the
> > # of DMA buffers to be allocated to just under that limit (it would need
> > to
> > change at different resolutions and bpp levels).  This should hopefully
> > prevent crashes.
> >=20
> > Jack
> >=20
> > -----Original Message-----
> > From: coriander-devel-admin@lists.sourceforge.net
> > [mailto:coriander-devel-admin@lists.sourceforge.net] On Behalf Of Damien
> > Douxchamps
> > Sent: Friday, November 19, 2004 2:51 AM
> > To: Jacob (Jack) Gryn
> > Cc: coriander devel list; linux 1394 development list
> > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> >=20
> > Hi Jacob, all,
> >=20
> > On Fri, 2004-11-19 at 16:04, Jacob (Jack) Gryn wrote:
> > > I think you've nailed the prob.
> > >=20
> > > I had coriander set to 10 DMA buffers.  When I lowered it down to 5, =
it
> > > started to work without crashing!  It explains why changing the frame
> > rate
> > > has no effect on it crashing, 1600x1200 at 16bits uses 3.66MB per fra=
me.
> > > 10 frames is about 36.6 megs.
> > >=20
> > > 1280x960 at 16bpp uses about 2.34MB/frame, 10 frames is about 23.4 me=
gs
> > (I
> > > guess this limit must be somewhere between 23.4 and 36.6 megs)
> > >=20
> > > The question now is: where does this DMA buffer limit come from?  Can=
 it
> > be
> > > extended?
> >=20
> > The reason behind this '30ish MB' limit for the DMA buffer is unknown to
> > me, and IIRC nobody on the libdc or linux1394-devel lists had an answer
> > either...
> >=20
> > Maybe someone has an idea now? :-)
> >=20
> > Damien
> >=20
> > > Jack
> > >=20
> > > -----Original Message-----
> > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be]=20
> > > Sent: Friday, November 19, 2004 1:51 AM
> > > To: Jacob (Jack) Gryn
> > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > >=20
> > > On Fri, 2004-11-19 at 15:35, Jacob (Jack) Gryn wrote:
> > > > The culprit appears to be at the following line in dc1394_capture.c
> > > >=20
> > > >=20=20
> > > >=20
> > > >     /* tell the video1394 system that we want to listen to the given
> > > > channel */
> > > >=20
> > > >     if (ioctl(camera->dma_fd, VIDEO1394_IOC_LISTEN_CHANNEL, &vmmap)=
 <
> > > > 0)
> > > >=20
> > > >=20=20
> > > >=20
> > > > at around line 280 (can't say exactly because of my fprintf lines
> > > > skews the line #s).
> > > >=20
> > > >=20=20
> > > >=20
> > > > Any ideas?  Looks like a kernel call to me, so either a bad paramet=
er
> > > > is passed to it, or there's a bug in the kernel (I'm hoping for the
> > > > first option).
> > >=20
> > > Well, it seems you will have to check that parameters are sent correc=
tly
> > > from coriander down to the function using the ioctl. If it's not a bad
> > > parameter I fear we have a kernel bug here.
> > >=20
> > > Another thought: how many DMA buffers do you use? I suppose you have
> > > around 4 buffers, right? This king of bug could be triggered if the
> > > total ring buffer size exceeds 20M (60M on some systems). Since you h=
ave
> > > 3.6 MB/frame, this limit might be reached quickly...
> > >=20
> > > > (note: the next fprintf after that line is after
> > > > vwait.channel=3Dchannel; I am assuming that the system won't crash =
by
> > > > setting simple variables, but let me know if you think this may be =
an
> > > > issue.)
> > >=20
> > > No problem here I think.
> > >=20
> > > Damien
> > >=20
> > > > Jack
> > > >=20
> > > >=20=20
> > > >=20
> > > > -----Original Message-----
> > > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be]=20
> > > > Sent: Friday, November 19, 2004 1:15 AM
> > > > To: Jacob (Jack) Gryn
> > > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > > >=20
> > > >=20=20
> > > >=20
> > > > On Fri, 2004-11-19 at 15:12, Jacob (Jack) Gryn wrote:
> > > >=20
> > > > > Apparently, coriander does not crash this way in raw1394 mode, on=
ly
> > > > in
> > > >=20
> > > > > video1394 mode.
> > > >=20
> > > > >=20
> > > >=20
> > > > > I'll go searching inside=20
> > > >=20
> > > > > dc1394_dma_setup_capture in libdc, see what I can find.
> > > >=20
> > > >=20=20
> > > >=20
> > > > OK.
> > > >=20
> > > >=20=20
> > > >=20
> > > > > I don't have talkd setup either..  In any case, I'll play with th=
is
> > > > a few
> > > >=20
> > > > > more minutes before I'm out for the night.=20=20
> > > >=20
> > > > >=20
> > > >=20
> > > > > I'll let you know what I find in libdc
> > > >=20
> > > >=20=20
> > > >=20
> > > > Oops. 00:39 for you... ;-)
> > > >=20
> > > >=20=20
> > > >=20
> > > > Damien
> > > >=20
> > > >=20=20
> > > >=20
> > > > > Jack
> > > >=20
> > > > >=20
> > > >=20
> > > > > -----Original Message-----
> > > >=20
> > > > > From: Damien Douxchamps [mailto:d.douxchamps@tele.ucl.ac.be]=20
> > > >=20
> > > > > Sent: Friday, November 19, 2004 12:39 AM
> > > >=20
> > > > > To: Jacob (Jack) Gryn
> > > >=20
> > > > > Subject: RE: [Coriander-devel] Coriander CVS Bugs
> > > >=20
> > > > >=20
> > > >=20
> > > > > On Fri, 2004-11-19 at 14:24, Jacob (Jack) Gryn wrote:
> > > >=20
> > > > > > BTW..
> > > >=20
> > > > > >=20
> > > >=20
> > > > > > If coriander crashes with the 'receive' being on, I need to reb=
oot
> > > > the
> > > >=20
> > > > > > computer, otherwise, reloading coriander and attempting to
> > > > 'receive' will
> > > >=20
> > > > > > give me the following error message: "(dc1394_capture.c)
> > > >=20
> > > > > > VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!"  (This happened when
> > > > testing
> > > >=20
> > > > > the
> > > >=20
> > > > > > 16 bit mode with ISO control being OFF)
> > > >=20
> > > > > >=20
> > > >=20
> > > > > > Any idea as to how I can release this channel is coriander (or
> > > > libdc) has
> > > >=20
> > > > > > crashed and locked it?
> > > >=20
> > > > >=20
> > > >=20
> > > > > Reloading the modules might help, but it's not always possible. In
> > > >=20
> > > > > general, such a fault indicates a low-level problem.
> > > >=20
> > > > >=20
> > > >=20
> > > > > Damien
> > > >=20
> > > > --=20
> > > >=20
> > > >   _    Damien Douxchamps
> > > >=20
> > > >  ('-   PhD Student / Research Assistant
> > > >=20
> > > >  //\   Image Processing Group, Communications Lab, UCL, Belgium
> > > >=20
> > > >  V_/_  http://www.tele.ucl.ac.be/view-people.php?id=3D46
> > > >=20
> > > >=20=20
> > --=20
> >   _    Damien Douxchamps
> >  ('-   PhD Student / Research Assistant
> >  //\   Image Processing Group, Communications Lab, UCL, Belgium
> >  V_/_  http://www.tele.ucl.ac.be/view-people.php?id=3D46
> >=20
> >=20
> >=20
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: InterSystems CACHE
> > FREE OODBMS DOWNLOAD - A multidimensional database that combines
> > robust object and relational technologies, making it a perfect match
> > for Java, C++,COM, XML, ODBC and JDBC. www.intersystems.com/match8
> > _______________________________________________
> > Coriander-devel mailing list
> > Coriander-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/coriander-devel
> >=20
> >=20
> >=20
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: InterSystems CACHE
> > FREE OODBMS DOWNLOAD - A multidimensional database that combines
> > robust object and relational technologies, making it a perfect match
> > for Java, C++,COM, XML, ODBC and JDBC. www.intersystems.com/match8
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >=20
>=20
>=20
--=20
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/view-people.php?id=3D46




