From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220001538.GA3855@phunnypharm.org>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011016.A10596@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220011016.A10596@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:17:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Thu, Feb 20, 2003 at 01:10:16AM +0100, Christoph Hellwig wrote:
> On Sun, Feb 16, 2003 at 01:28:41AM -0500, Ben Collins wrote:
> > FYI, I just did an initial test of this patch and it did not succeed in
> > adding any of the drives to the scsi layer. It only registered the
> > driver (no hosts). Haven't looked into yet (will do tomorrow), but
> > figured you'd want to know the status of the patch.
> 
> Hmm, can you stick a debug printk just before the scsi_add_host() call?

I know the scsi_add_host gets called, and it adds the host (shows in
/proc/scsi/sbp2/X). No devices are being added and to be honest I can't
see how they would be added. At the point where scsi_add_host() is
called, there are no 1394 devices being probed. Only after add-host is
called does the 1394 nodemgr start matching devices with drivers, and
then then sbp2_probe() function is called for each one.

However, that function merely sets up the internal sbp2 structures,
which appears to be nothing to do with the scsi layer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



