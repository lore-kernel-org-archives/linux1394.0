From: Erik Andersen <andersen@codepoet.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220005259.GA24040@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030220003150.GD3855@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:53:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Christoph Hellwig <hch@lst.de>, jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Wed Feb 19, 2003 at 07:31:50PM -0500, Ben Collins wrote:
> > I.e. you get a scsi host registered but not any scsi device attached to
> > it?  Unless I understand the code even less than I though this is the
> > behaviour that was present before my patch and I didn't intend to change
> > it.  In Linux 2.5 we could probably implement that behaviour using the
> > new scsi_add_single_device() / scsi_remove_single_device() or maybe
> > code that is derived from them, but I think that shouldn't be mixed
> > up with this patch that only fixes the hotplug behaviour for the
> > hosts.
> 
> I've never had to use the /proc interface to add/remove devices. It's
> always worked from the sbp2 driver detecting it.
> 
> I think the scsi_add_single_device/scsi_remove_single_device would be
> the best way to go. I am thinking about switching sbp2 to use the 1394

This is what I did for 2.4.x...  Since linux 2.4 now has
scsi_add_single_device and scsi_remove_single_device, the first
patch is probably not necessary (except for the 2.4.x branch),
but something like the second patch is certainly in order:

http://codepoet.org/kernel/093-scsi_add_remove_single
http://codepoet.org/kernel/094-ieee1394-hotplug
 
 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



