From: Ben Collins <bcollins@debian.org>
Subject: Re: 200GB WD drive only 137GB usable
Message-ID: <20030313222336.GB563@phunnypharm.org>
References: <20030313220255.GA1396@cicero.werkleitz.de>
Mime-Version: 1.0
In-Reply-To: <20030313220255.GA1396@cicero.werkleitz.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:25:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 13, 2003 at 11:02:55PM +0100, Martin Mueller wrote:
> Hi,
> 
> first of all my thanks to all of the ieee1394 developers for their
> good work. I'm one of those numerous people you never hear of, until
> they run into a problem ... :-)
> 
> I use Linux-ieee1394 only to access sbp-2 drives (IDE -> firewire).
> 
> Today I got a 200GB Western Digital drive from a friend to copy him a
> debian mirror onto it. Sticking it into my external DataFab FireWire
> enclosure and into the bus, the Linux kernel recognizes the disk only
> as an 137GB drive (268435455 sectors). 
> 
> The bridge is an Oxford Semiconductor 911, so my question is, what is
> the reason, the disk shows only up as a 137GB drive? Is it the Oxford
> bridge, SCSI stack or the sbp2 module?
> 
> If it's the oxford bridge, then my question is if there are any
> firewire <-> ide bridges, that support larger disks than 137GB?

It's the bridge. You need to find one that supports LBA48. I don't know
of any personally.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



