From: Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220011016.A10596@lst.de>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030216062841.GC1748@phunnypharm.org>; from bcollins@debian.org on Sun, Feb 16, 2003 at 01:28:41AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:11:19 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Christoph Hellwig <hch@lst.de>, jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Sun, Feb 16, 2003 at 01:28:41AM -0500, Ben Collins wrote:
> FYI, I just did an initial test of this patch and it did not succeed in
> adding any of the drives to the scsi layer. It only registered the
> driver (no hosts). Haven't looked into yet (will do tomorrow), but
> figured you'd want to know the status of the patch.

Hmm, can you stick a debug printk just before the scsi_add_host() call?




