From: Ben Collins <bcollins@debian.org>
Subject: Re: Deadlock appears fixed
Message-ID: <20030209143900.GJ2522@phunnypharm.org>
References: <20030208185740.GB2583@plasma.fission.fusion.megatomic.com> <20030209012936.GD2522@phunnypharm.org> <1044793215.562.32.camel@zion.wanadoo.fr>
Mime-Version: 1.0
In-Reply-To: <1044793215.562.32.camel@zion.wanadoo.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  9 06:41:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: James Klicman <james@klicman.org>, linux1394-devel@lists.sourceforge.net

On Sun, Feb 09, 2003 at 01:20:15PM +0100, Benjamin Herrenschmidt wrote:
> 
> > I got this aswell. I fixed it be doing sbp2_max_outstanding_cmds=32 when
> > I loaded the sbp2 module. Could be we need to do this by default.
> 
> Looking at the code, that's strange. We should have pre-allocated
> enough request packets in advance. Either the SCSI layer is calling
> us with more than we say it we can queue, we leak requests, or
> we need potentially more packets (for use by reset_agent() ?)
> 
> Also, aren't there cases where sbp2_link_orb_command() can fail
> without releasing the orb nor queuing it ? I noticed we don't
> even care about sbp2_link_orb_command() result code, thus we
> don't notify the SCSI layer that the command have been dropped.
> 
> (Looking at whatever is currently in 2.4.21-pre4)

It's possible we aren't allocating enough spares for side cases. I doubt
we are leaking. If we were, it's a set amount and not constant, else we
would still end up with the same error after some time (and I've burned
several CD's and DVD's on this setting).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



