Subject: Re: Deadlock appears fixed
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <20030209012936.GD2522@phunnypharm.org>
References: <20030208185740.GB2583@plasma.fission.fusion.megatomic.com>
	 <20030209012936.GD2522@phunnypharm.org>
Message-Id: <1044793215.562.32.camel@zion.wanadoo.fr>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  9 04:19:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: James Klicman <james@klicman.org>, linux1394-devel@lists.sourceforge.net

> I got this aswell. I fixed it be doing sbp2_max_outstanding_cmds=32 when
> I loaded the sbp2 module. Could be we need to do this by default.

Looking at the code, that's strange. We should have pre-allocated
enough request packets in advance. Either the SCSI layer is calling
us with more than we say it we can queue, we leak requests, or
we need potentially more packets (for use by reset_agent() ?)

Also, aren't there cases where sbp2_link_orb_command() can fail
without releasing the orb nor queuing it ? I noticed we don't
even care about sbp2_link_orb_command() result code, thus we
don't notify the SCSI layer that the command have been dropped.

(Looking at whatever is currently in 2.4.21-pre4)

Regards,
Ben.



