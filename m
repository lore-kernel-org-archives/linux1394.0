From: Mike Duckett <mduckett@madplanets.net>
Subject: Re: [patch] sbp2 fixes (SMP deadlock, save flags)
References: <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de> <20030205125605.GL489@phunnypharm.org>
In-Reply-To: <20030205125605.GL489@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200302052339.15943.mduckett@pompei.madplanets.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  5 20:42:05 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Sancho Dauskardt <sda@bdit.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wednesday 05 February 2003 07:56 am, Ben Collins wrote:
>
> Your patch has been applied. Be prepared to help debug any problems it
> may cause :)

Shouldn't we use the sb2_spin_lock/unlock (i.e #define on line 524) instead of 
spin_lock_irqsave/restore?

This applies to the linux-2.4 branch.

-Mike



