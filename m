From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: RE: Question
In-Reply-To: <NDBBLGIKBJENLAMOLFHGIELNBBAB.mknecht@controlnet.com>
Message-ID: <Pine.LNX.4.50.0301231743450.20016-100000@nemesis.cs.yorku.ca>
References: <NDBBLGIKBJENLAMOLFHGIELNBBAB.mknecht@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 23 14:49:05 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Hi again,

Thanks for all of your help.  I guess the best solution is to use a PC
with multiple PCI bus'es.

One more question, does Linux actually support the 1394b cards?  I found
an OHCI card from Indigita at :
http://www.indigita.com/products/hostadapters/idt88xpci.html

This has a 64-bit,66MHz PCI bus interface.  Also, if so, has the OHCI spec
changed for these cards?  I.e. what is the maximum packet size for these.
Basically, could one card support 4 cameras at 640x480@30fps in Mono or
Color (YUV411)?

Thanks

-- Andrew



On Thu, 23 Jan 2003, Mark Knecht wrote:

> Or a server architecture for the PC that has multiple PCI buses in it. I got
> a server from Dell a couple of years ago that has two separate 66MHz PCI
> buses. This would get you double the bandwidth now, with existing cards, and
> 8X later when you get a bunch of 66MHz PCI 1394b cards.
>
> > -----Original Message-----
> > From: linux1394-devel-admin@lists.sourceforge.net
> > [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Andrew
> > Hogue
> > Sent: Thursday, January 23, 2003 10:48 AM
> > To: Johannes Deisenhofer
> > Cc: linux1394-devel@lists.sourceforge.net
> > Subject: Re: Question
> >
> >
> > Hi,
> >
> > > I doubt it that such a card exists, because the IEEE1394 bandwith is
> > > lower than 33MHz/32bit PCI.
> > >
> > > Solution to your problem: Use multiple cards, and use a board with
> > > multiple independent PCI busses. Server-class chipsets have that,
> > > like those from Serverworks.
> >
> > Using multiple cards doesn't help much.  It will only allow me to
> > "connect" more cameras on one pc... this is what I currently do.  The
> > problem is the PCI bus bandwidth.  If you are streaming data from too many
> > cameras then you hit the hard limit of the PCI bus and funny problems
> > occur in the images.  I've found that 4 cameras on 2 cards works properly,
> > but 8 on 4 cards obviously doesn't.
> >
> > Thus, the real solution is to use a higher bandwidth PCI bus, i.e.
> > 64bit@66MHz or 32bit@66MHz instead of the current 33bit@33MHz cards.  This
> > will allow more data on the bus and thus increase the number of cameras
> > you can connect to.  I guess one could use a computer with a PCI-X bus,
> > but I don't think a Firewire card exists yet for this.  If it does, I
> > would certainly like to know who sells them.
> >
> > > Another solution that I could think off:
> > >
> > > Use a 1394b card (these should come with 64bit/66MHz PCI, since they
> > > can actually use it) and a 1394b hub.
> >
> > Do they actually exist?  Who sells them?  Is there Linux support for them
> > in the newer kernels?
> >
> > I've seen cards that will connect to the 66MHz bus'es but I'm unsure if
> > they actually run at 66MHz.
> >
> > Thanks,
> >
> > -- Andrew
> >
> >
> > -------------------------------------------------------
> > This SF.NET email is sponsored by:
> > SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> > http://www.vasoftware.com
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> >
>
>
>
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>



