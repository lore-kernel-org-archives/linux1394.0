From: Ben Collins <bcollins@debian.org>
Subject: Re: [patch] sbp2 fixes (SMP deadlock, save flags)
Message-ID: <20030206170428.GF523@phunnypharm.org>
References: <200302052339.15943.mduckett@pompei.madplanets.net> <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de> <20030205125605.GL489@phunnypharm.org> <200302052339.15943.mduckett@pompei.madplanets.net> <5.0.2.1.2.20030206093101.03bcb160@pop.puretec.de>
Mime-Version: 1.0
In-Reply-To: <5.0.2.1.2.20030206093101.03bcb160@pop.puretec.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 09:06:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sancho Dauskardt <sda@bdit.de>
Cc: Mike Duckett <mduckett@madplanets.net>, linux1394-devel@lists.sourceforge.net

> You mean 'hardcoding' SBP2_USE_REAL_SPINLOCKS 1 ?
> I guess there's no reason not to always use spinklocks....

On UP, the usage was the same either way we defined
SBP2_USE_REAL_SPINLOCKS anyway. On SMP, you just can't expect to live
without them.

Patches applied, thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



