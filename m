From: Martin Mueller <mm@sig21.net>
Subject: Re: 200GB WD drive only 137GB usable
Message-ID: <20030313224814.GC1396@cicero.werkleitz.de>
References: <20030313220255.GA1396@cicero.werkleitz.de> <20030313222336.GB563@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030313222336.GB563@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:49:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 13, 2003 at 05:23:36PM -0500, Ben Collins wrote:
> On Thu, Mar 13, 2003 at 11:02:55PM +0100, Martin Mueller wrote:
> > 
> > The bridge is an Oxford Semiconductor 911, so my question is, what is
> > the reason, the disk shows only up as a 137GB drive? Is it the Oxford
> > bridge, SCSI stack or the sbp2 module?
> > 
> > If it's the oxford bridge, then my question is if there are any
> > firewire <-> ide bridges, that support larger disks than 137GB?
> 
> It's the bridge. You need to find one that supports LBA48. I don't know
> of any personally.

Ah, thanks, that's what I feared ... well, I'll have a look if I find
one.

bye
  MM
--
The day Microsoft makes something that doesn't suck is probably
the day they start making vacuum cleaners.



