From: Ben Collins <bcollins@debian.org>
Subject: Re: Bug report: 2.4.21 kernel
Message-ID: <20030618031648.GK542@hopper.phunnypharm.org>
References: <Pine.LNX.4.53.0306172328090.16946@blake.timetraveller.org> <20030618025027.GI542@hopper.phunnypharm.org> <20030618041135.GA16163@codepoet.org> <20030618031213.GJ542@hopper.phunnypharm.org> <20030618042013.GA16353@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20030618042013.GA16353@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 21:25:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Andersen <andersen@codepoet.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 17, 2003 at 10:20:14PM -0600, Erik Andersen wrote:
> On Tue Jun 17, 2003 at 11:12:13PM -0400, Ben Collins wrote:
> > On Tue, Jun 17, 2003 at 10:11:35PM -0600, Erik Andersen wrote:
> > > On Tue Jun 17, 2003 at 10:50:28PM -0400, Ben Collins wrote:
> > > > > Hi all.  I looked at the list archives but saw no report of this...
> > > > 
> > > > You didn't look hard enough then :)
> > > > 
> > > > 
> > > > Search for, download and use the rescan-scsi-bus.sh script.
> > > 
> > > Or apply my scsi_add_remove_single patch 
> > >     http://codepoet.org/scsi_add_remove_single.patch
> > > and then edit linux/drivers/ieee1394/sbp2.c and enable 
> > > SBP2_USE_SCSI_ADDREM_HACK....
> > 
> > We really need to beat some scsi folks over the head for not letting
> > this patch into 2.4.x. I've been using it a lot.
> 
> Perhaps it is time for pester people again about it....
> Who knows?  Maybe we'll get lucky?

I emailed linux-kernel and linux-scsi about it, asking for comments, and
got _nothing_.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



