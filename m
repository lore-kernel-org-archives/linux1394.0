Subject: Re: SBP2 hotplug doesn't update /proc/partitions
From: Torrey Hoffman <thoffman@arnor.net>
In-Reply-To: <20030612195209.GA5029@codepoet.org>
References: <1054770509.1198.79.camel@torrey.et.myrio.com>
	 <3EDE870C.1EFA566C@digeo.com>
	 <1054838369.1737.11.camel@torrey.et.myrio.com>
	 <20030605175412.GF625@phunnypharm.org>
	 <1054858724.3519.19.camel@torrey.et.myrio.com>
	 <20030606025721.GJ625@phunnypharm.org>
	 <1055446080.3480.291.camel@torrey.et.myrio.com>
	 <20030612195209.GA5029@codepoet.org>
Message-Id: <1055448472.1789.13.camel@torrey.et.myrio.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 12 13:09:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Ben Collins <bcollins@debian.org>, Andrew Morton <akpm@digeo.com>, linux firewire devel <linux1394-devel@lists.sourceforge.net>, Linux Kernel <linux-kernel@vger.kernel.org>

On Thu, 2003-06-12 at 12:52, Erik Andersen wrote:
...
> > fdisk /dev/sda believes the drive is only 120 GB but has a single 250 GB
> > partition:
> 
> I strongly suspect your 1394 to IDE bridge is an ATA5 device, and
> is therefore limited to supporting drives less than 128 GB.  That
> is the case for my firewire drives, so I keep them populated with
> 120 GB drives and I put my 200 GB drives elsewhere....

Thanks for the tip, but no, the enclosure with the 250 GB drive does
support ATA 6.  However, the other enclosure with the 120 GB drive is
ATA 5 only. 

After rebooting, I am able to mount the 250 GB reiserfs partition, 
and I'm pretty sure that reiserfs accesses data past the 120 GB boundary
during the mount process.  (I only have 8 GB of data on the partition at
the moment though...)

More bug reports on sbp2 coming in a second :-)

Torrey




