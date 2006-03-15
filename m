From: Matthias Haenel <mhaenel@baumeroptronic.de>
Subject: Re: kernel 2.6.12.4 CSR_BROADCAST_CHANNEL problem
References: <B24387D33D980A478A2BE113479D3D46C2CF40@SERVER-FILE-4> <4417098F.1050609@s5r6.in-berlin.de>
In-Reply-To: <4417098F.1050609@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200603151309.56537.mhaenel@baumeroptronic.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 15 04:04:01 2006
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

Stefan Richter wrote:
> Matthias H=E4nel wrote:
> > we are facing a serious problem on a system that runs with kernel
> > 2.6.12.4. Actually, the problem occures in case of a
> > CSR_BROADCAST_CHANNEL command followed by the FORCE_ROOT phy packet. The
> > behaviour on the bus seems to be correct but the PC doesn't response to
> > any write- or read request from our devices but it sends writeblockreq,
> > writereq and readreq's.
>
> Do you mean you have a Linux PC a some other devices; the Linux PC acts
> as IRM, and after it did, the Linux PC is unable to process incoming
> asynchronous requests?

Yes, there is just the Linux PC that acts as IRM and it does not respond to=
=20
asynchronous requests anymore. The funny thing is that writerequests from t=
he=20
PC are sent to the bus properly.=20

> Or is one of the external devices acting as IRM and thereby shutting the
> Linux PC up?

No, the external device is not "IRM"-able.

> > In other words the receive "channel" (channel is of course
> > the wrong terminology) is blocked in some way.
>
> It might be the Asynchronous Receive DMA context program.

Well, it's pretty weird since we have never seen a problem like this for 2=
=20
year. There is still a small chance that it might be a hardware problem.

> > I assume it has something to do with the problem that's described and
> > fixed by this patch from Stefan:
> > http://marc.theaimsgroup.com/?l=3Dlinux1394-devel&m=3D113370052624172&w=
=3D2
> >
> > The patch seems to be integrated in 2.6.15, as well. Probably it's worth
> > a try?
>
> Of course the patch works around bugs of some non-Linux devices, not of
> the Linux host itself.

Ok, I just tried to reproduce it on a second PC but it does not occur.

> > Did anybody see a similar behaviour in the past? I have never seen a
> > problem like that in 2.6.9 or earlier.
>
> A diff of nodemgr.c between 2.6.9 and 2.6.12 does not show changes to
> the IRM code. Maybe its something below that or something entirely
> different.

Well, sure it can be something totally different. I think I'll need some mo=
re=20
investigation and testing. If you have an idea please let me know.

regards
Matthias



