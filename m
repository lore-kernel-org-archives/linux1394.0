From: Erik Andersen <andersen@codepoet.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220012415.GA24898@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org> <20030220005259.GA24040@codepoet.org> <20030220022041.A11019@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220022041.A11019@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 17:25:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: Ben Collins <bcollins@debian.org>, jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Thu Feb 20, 2003 at 02:20:41AM +0100, Christoph Hellwig wrote:
> On Wed, Feb 19, 2003 at 05:52:59PM -0700, Erik Andersen wrote:
> > This is what I did for 2.4.x...  Since linux 2.4 now has
> 
> 					      ^^^^^ I guess you mean 2.5

Oops yes. typo.

> > scsi_add_single_device and scsi_remove_single_device, the first
> > patch is probably not necessary (except for the 2.4.x branch),
> > but something like the second patch is certainly in order:
> 
> scsi_add_single_device and scsi_remove_single_device are private
> to the scsi midlayer and ieee1394 should not use them directly.
> There will be a saner interface for it soon and those two might
> disappear again.

A saner interface would be nice.  :)

> > http://codepoet.org/kernel/093-scsi_add_remove_single
> 
> Well, this is different from the 2.5 functions of the same name..

Sure -- these are just some quick hacks since I wanted hotplug
to actually work on 2.4.x and this was the least invasive way
of making it go.

> > http://codepoet.org/kernel/094-ieee1394-hotplug
> 
> For 2.5 sbp2_init_has_finished_initializing isn't needed anymore and
> the interface to the scsi layer will be a bit different, but that's how
> I think it should work in principle, yes.

cool

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



