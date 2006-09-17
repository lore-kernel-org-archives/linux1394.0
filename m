Date: Sun, 17 Sep 2006 23:53:17 +0200
From: Francois Romieu <romieu@fr.zoreil.com>
Subject: Re: [PATCH] ieee1394: raw1394: arm functions slept in atomic context
Message-ID: <20060917215317.GA2016@electric-eye.fr.zoreil.com>
References: <tkrat.c06162a76410396f@s5r6.in-berlin.de>
	<450ADDF9.9030508@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <450ADDF9.9030508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter <stefanr@s5r6.in-berlin.de> :
> I wrote:
> > Sleeping functions like copy_to_user were accessed inside spinlocks in
> > raw1394's arm_register, arm_unregister, arm_get_buf, arm_set_buf.
> 
> BTW, these functions and the other ARM handlers in raw1394 are almost
> entirely enclosed into spinlock_irqsave. There _may_ be room to minimize
> the lock-protected regions. I haven't looked closely at the locking in
> the iso parts and transaction parts of raw1394.

While you are at it, flags is not needed in arm_{register/unregister} nor
in arm_{get/set}_vuf: all these functions are issued in an irq always-enabled
section.

-- 
Ueimor



