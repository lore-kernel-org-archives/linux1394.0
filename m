From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310221244.09091.adq@lidskialf.net> <20031022133500.GW518@phunnypharm.org>
In-Reply-To: <20031022133500.GW518@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200310221631.59791.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 09:04:04 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wednesday 22 Oct 2003 2:35 pm, Ben Collins wrote:
> On Wed, Oct 22, 2003 at 12:44:09PM +0100, Andrew de Quincey wrote:
> > On Friday 17 Oct 2003 9:35 am, Andrew de Quincey wrote:
> > > > Well, we only got one selfid, and only show one active node. This is
> > > > all outside the realm of the kernel, and down to the hardware. We
> > > > can't force it to see something, we can only probe what it tells us
> > > > is there. And it's not telling us about the iPod.
> > > >
> > > > Is this the same whether the iPod is attached at module load or not?
> > >
> > > Yeah, I've tried lots of different combinations.. plugging it in after
> > > the modules are loaded, leaving it in, replugging it etc with no luck.
> >
> > Hi, any update on things you want me to try out?
>
> A different ohci1394 card? As I said, the card is only showing us one
> device is attached, which is the host itself. It doesn't show any sign
> of the iPod. There's nothing the drivers can do about that.

It works perfectly on 2.4.22 though.





