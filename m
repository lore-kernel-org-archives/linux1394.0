From: Ben Collins <bcollins@debian.org>
Subject: Re: multiple LUN support?
Message-ID: <20030310220033.GC388@phunnypharm.org>
References: <OLEAJILPACPICKCLJJHCEEKCDHAA.jamesg@uroam.com> <1047331777.3259.5.camel@dvd.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1047331777.3259.5.camel@dvd.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 14:03:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: jamesg@uroam.com, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, iowa@gmx.net

On Mon, Mar 10, 2003 at 04:29:37PM -0500, Dan Dennedy wrote:
> I am also working with DVD-RW and DVD+RW drives over 1394. Tools that
> use the SCSI generic interface work okay with DVD-R/RW. However,
> dvd+rw-tools is using the SCSI CDROM interface, and it always reports a
> read only filesystem even though I changed permissions on the devfs
> filename. Also, I recall trying to use the raw driver interface on a
> DVD-RW drive and running into the same problem. Is there something
> within sbp2.c that is flagging these devices with a read only
> filesystem? I am starting to look in the source now, but hopefully it is
> a quick answer.
> 
> I have experience with parsing config ROM, so I will look at nodemgr
> changes required. Thanks for the hint.

I'm using DVD+RW/DVD+R (Sony 500U) in a firewire enclosure right now.

To get DVD+RW writing working I used an mmc3 patch to the block layer
that allows me to write directly to the device (even mkfs/mount-rw it).

The patch is by Andy Polyakov and applies cleanly to 2.4.x. Haven't
tried porting it to 2.5.x yet. It works via the scsi sr (cdrom) layer,
and allows /dev/sr0 (e.g.) to written to directly for DVD+RW media.

FYI, I used dvdrecord for DVD+R, DVD-R and DVD-RW media.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



