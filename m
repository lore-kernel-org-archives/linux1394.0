From: Dan Dennedy <dan@dennedy.org>
Subject: Re: iso resource allocation (was Re: [ANNOUNCE] New firewire stack)
Date: Sun, 14 Jan 2007 23:59:22 -0800
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
	<457B3AAE.60203@s5r6.in-berlin.de> <20061211075007.45560@gmx.net>
In-Reply-To: <20061211075007.45560@gmx.net>
MIME-Version: 1.0
Message-Id: <200701142359.22864.dan@dennedy.org>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: krh@bitplanet.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sunday 10 December 2006 23:50, Alexander Neundorf wrote:
> Von: Stefan Richter <stefanr@s5r6.in-berlin.de>
> > Kristian H=F8gsberg wrote:
> > > On 12/7/06, David Moore <dcm@mit.edu> wrote:
> > > I've been thinking about this too, and I also think this is something
> > > we may need to handle in the kernel.  On the other hand, if the kernel
> > > just issued a bus reset when an application released the device
> > > handle, those resources would be freed automatically.
> >
> > IMO bus resets should only be issued
> >  - if the local ROM was changed,
> >  - if the local node is bus manager or IRM and has to issue the bus
> >    reset in this role as mandated by the spec.
> >
> > *If* you are going to centralize _resource allocation_, then centralize
> > also _resource re-allocation_ and _de-allocation_. But don't misuse
> > bus resets as a shortcut iso resource deallocation. That would be very
> > uncooperative.
>
> AFAIK e.g. on OS X a bus reset is issued whenever an application which us=
es
> firewire exits. So they seem to handle it this way.

I know this is rather old, but I was catching up on some old posts. I have =
had=20
such horrible experience with bandwidth allocation that I never do it in my=
=20
applications. As I recall, some devices allocated bandwidth when I did not=
=20
expect them to. And when attempting to use multiple DV devices @S100, the=20
bandwidth just consumed too quickly. I would know that the bandwidth was no=
t=20
all in use, but checking for bandwidth and implementing allocation ended up=
=20
preventing usage of an application that ought to be able to work fine. Mayb=
e=20
I just had a bad experience with one device--it's been a while.

This is just a warning that we could end up harming user experience. So, I=
=20
kinda understand the OSX motivation to add bus resets. I just seems that BA=
=20
only works well under controlled bus environments and not a diverse, genera=
l=20
purpose one. I do implement channel allocation in dv1394d and dvgrab, and=20
have had good success with it. When something goes awry with a failure to=20
deallocate, there are still a number of channels  to work with. :-)



