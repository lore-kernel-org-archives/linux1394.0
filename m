From: Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220011845.C10596@lst.de>
References: <20030211104206.A21359@lst.de> <20030217150145.GD1748@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030217150145.GD1748@phunnypharm.org>; from bcollins@debian.org on Mon, Feb 17, 2003 at 10:01:45AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:20:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Mon, Feb 17, 2003 at 10:01:45AM -0500, Ben Collins wrote:
> What I would rather do is initialize a SCSI Host per 1394 Host as we do
> now. And then with each insertion of a new device, I would create a
> hostdata kept structure for local info, and call back to the scsi layer
> to probe and initialize this new target. There doesn't appear to be a
> way to do that though.
> 
> Any suggestions?

I think it should be doable with a few changes to exported the needed
scanning functions from the scsi midlayer.  Give me some time for
thinking about it more and I'll submit a completly untested patch for
it :)




