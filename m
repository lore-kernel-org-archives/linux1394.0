From: Erik Andersen <andersen@codepoet.org>
Subject: Re: Still EXPERIMENTAL?
Message-ID: <20021021230308.GA21309@codepoet.org>
Reply-To: andersen@codepoet.org
References: <3DB4560F.3080705@ict.tuwien.ac.at> <200210212234.g9LMYbTE030108@hirsch.in-berlin.de> <20021021224228.GA21038@codepoet.org> <20021021224613.GW536@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021021224613.GW536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 16:04:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon Oct 21, 2002 at 06:46:13PM -0400, Ben Collins wrote:
> On Mon, Oct 21, 2002 at 04:42:28PM -0600, Erik Andersen wrote:
> > On Tue Oct 22, 2002 at 12:37:32AM +0200, Stefan Richter wrote:
> > > Another, more specific issue: Cardbus 1394 cards are not fully
> > > functional yet. Well, their functionality is actually a superset
> > > of that of PCI 1394 cards already (hotplug insertion works), but
> > > suspend/resume and hot ejection can bring the whole system down.
> > 
> > Seconded.  I have certainly seen my Cardbus 1394 cards
> > lock up the whole system on resume.
> 
> I have a CardBus OHCI firewire card. Problem is, I have no machine to
> put it in.
> 
> Besides that, I've never see any patches relating to this. I'd love for
> cardbus support to be in the kernel, but it seems everyone wants to rely
> on the ohci1394_cb stuff, and so nothing ever gets back to us.

Nope.  I took a look at porting the ohci1394_cb stuff, but it was
going to be messy and I prefer to not have pcmcia-cs get
involved.  I just use the 1394 stuff (as provided via the daily
snapshots or more recently cvsweb tarballs).  I have pcmcia-cs
configured to ignore cardbus stuff and I use the hotplug driver
to do on-demand driver loading.  It works great (esp w/my hotplug
scsi patches).  Except when doing a resume, when it locks up my
Dell laptop.  So far, my workaround has been to remove all 1394
devices, unload all 1394 kernel modules, and then remove my 1394
CardBus card -- after which doing a suspend/resume works just
fine.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



