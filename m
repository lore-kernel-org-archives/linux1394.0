From: Ben Collins <bcollins@debian.org>
Subject: Re: [patch] sbp2 fixes (SMP deadlock, save flags)
Message-ID: <20030206045426.GC523@phunnypharm.org>
References: <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de> <20030205125605.GL489@phunnypharm.org> <200302052339.15943.mduckett@pompei.madplanets.net>
Mime-Version: 1.0
In-Reply-To: <200302052339.15943.mduckett@pompei.madplanets.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  5 20:56:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Duckett <mduckett@madplanets.net>
Cc: Sancho Dauskardt <sda@bdit.de>, linux1394-devel@lists.sourceforge.net

On Wed, Feb 05, 2003 at 11:39:15PM -0500, Mike Duckett wrote:
> On Wednesday 05 February 2003 07:56 am, Ben Collins wrote:
> >
> > Your patch has been applied. Be prepared to help debug any problems it
> > may cause :)
> 
> Shouldn't we use the sb2_spin_lock/unlock (i.e #define on line 524) instead of 
> spin_lock_irqsave/restore?
> 
> This applies to the linux-2.4 branch.

I've considered removing that whole bit anyway. The defines are cruft
left over from when serialize_io was forced and sbp2 on SMP didn't work
at all.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



