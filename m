From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030211160330.GY2522@phunnypharm.org>
References: <20030211104206.A21359@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030211104206.A21359@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 11 08:05:14 2003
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

Thanks. I'll see if I can test it in the next few days.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



