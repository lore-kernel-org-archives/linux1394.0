From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030217150145.GD1748@phunnypharm.org>
References: <20030211104206.A21359@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030211104206.A21359@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 17 07:03:23 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Tue, Feb 11, 2003 at 10:42:07AM +0100, Christoph Hellwig wrote:
> This patch moves over the sbp2 driver in 2.5.60 to my new scsi_add_host /
> scsi_remove_host scheme to allow proper hotplugging of hosts.  This
> should allow the driver to detect any new ieee1394 stroage device at
> runtime.  Unfortunately I don't have any ieee1394 hardware so the patch
> is likely to be totally hosed - but it should be a guide on how to get
> this working in 2.5 anyway and remove lots of cruft due to the <= 2.4
> scsi midlayer misdesign.

I'm hoping that since this is your new model, you can help me understand
some things with it :)

I'll be completely honest and admit that I didn't know too much about
the old model, even with regard to the SBP-2 driver.

Seems that back with 2.2.x and early 2.4.x (before we had our own
hotplug functionality) that the SBP-2 driver would simply initialize a
SCSI host entry for each 1394 card inserted. It would then be called to
detect the devices by the SCSI layer, in which it would then probe each
device attached to the 1394 bus to see if it was an SBP-2 device.

Now, with our hotplug model, we too hot plugging of the devices and
attached those to the SCSI host.

This new model seems to allow for hotplug in all cases, but I am
uncertain how to best take advantage of it. The USB storage layer
handles it quite differently than we do. It creates a new host for each
device. IOW, one host-per-device. This seems pretty wasteful to me,
unless there's some benefit I can't see.

What I would rather do is initialize a SCSI Host per 1394 Host as we do
now. And then with each insertion of a new device, I would create a
hostdata kept structure for local info, and call back to the scsi layer
to probe and initialize this new target. There doesn't appear to be a
way to do that though.

Any suggestions?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



