From: Erik Andersen <andersen@codepoet.org>
Subject: Re: Still EXPERIMENTAL?
Message-ID: <20021021233107.GA22034@codepoet.org>
Reply-To: andersen@codepoet.org
References: <3DB4560F.3080705@ict.tuwien.ac.at> <200210212234.g9LMYbTE030108@hirsch.in-berlin.de> <20021021224228.GA21038@codepoet.org> <20021021224613.GW536@phunnypharm.org> <20021021230308.GA21309@codepoet.org> <20021021231922.GB536@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021021231922.GB536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 16:32:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon Oct 21, 2002 at 07:19:22PM -0400, Ben Collins wrote:
> > Nope.  I took a look at porting the ohci1394_cb stuff, but it was
> > going to be messy and I prefer to not have pcmcia-cs get
> > involved.  I just use the 1394 stuff (as provided via the daily
> > snapshots or more recently cvsweb tarballs).  I have pcmcia-cs
> > configured to ignore cardbus stuff and I use the hotplug driver
> > to do on-demand driver loading.  It works great (esp w/my hotplug
> > scsi patches).  Except when doing a resume, when it locks up my
> > Dell laptop.  So far, my workaround has been to remove all 1394
> > devices, unload all 1394 kernel modules, and then remove my 1394
> > CardBus card -- after which doing a suspend/resume works just
> > fine.
> 
> Sounds like we just need to implement a suspend/resume event? Pointers
> would be helpful, and I'll add it to the todo.

<puzzled>  Pointers to what?

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



