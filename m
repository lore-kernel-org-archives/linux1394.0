From: Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220011945.A10681@lst.de>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011016.A10596@lst.de> <20030220001538.GA3855@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030220001538.GA3855@phunnypharm.org>; from bcollins@debian.org on Wed, Feb 19, 2003 at 07:15:39PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:21:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Wed, Feb 19, 2003 at 07:15:39PM -0500, Ben Collins wrote:
> I know the scsi_add_host gets called, and it adds the host (shows in
> /proc/scsi/sbp2/X). No devices are being added and to be honest I can't
> see how they would be added. At the point where scsi_add_host() is
> called, there are no 1394 devices being probed. Only after add-host is
> called does the 1394 nodemgr start matching devices with drivers, and
> then then sbp2_probe() function is called for each one.
> 
> However, that function merely sets up the internal sbp2 structures,
> which appears to be nothing to do with the scsi layer.

Okay, that's what I expected.  It's fixable without too much hazzle, but
it's not related at all to the patch I submitted.




