Message-Id: <5.0.2.1.2.20030206092915.03bc8450@pop.puretec.de>
From: Sancho Dauskardt <sda@bdit.de>
Subject: Re: [patch] sbp2 fixes (SMP deadlock, save flags)
In-Reply-To: <200302052339.15943.mduckett@pompei.madplanets.net>
References: <20030205125605.GL489@phunnypharm.org>
 <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de>
 <20030205125605.GL489@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 00:28:03 2003
Content-Type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Duckett <mduckett@madplanets.net>, Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

At 23:39 05.02.03 -0500, Mike Duckett wrote:
>On Wednesday 05 February 2003 07:56 am, Ben Collins wrote:
> >
> > Your patch has been applied. Be prepared to help debug any problems it
> > may cause :)
>
>Shouldn't we use the sb2_spin_lock/unlock (i.e #define on line 524) 
>instead of
>spin_lock_irqsave/restore?

My idea was to do it the same way scsi.c does it (in queuecommand)...

- sda




