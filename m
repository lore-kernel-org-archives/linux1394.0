Message-ID: <450ED164.7000800@s5r6.in-berlin.de>
Date: Mon, 18 Sep 2006 19:03:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: raw1394: arm functions slept in atomic context
References: <tkrat.c06162a76410396f@s5r6.in-berlin.de>
	<450ADDF9.9030508@s5r6.in-berlin.de>
	<20060917215317.GA2016@electric-eye.fr.zoreil.com>
In-Reply-To: <20060917215317.GA2016@electric-eye.fr.zoreil.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Romieu <romieu@fr.zoreil.com>
Cc: linux1394-devel@lists.sourceforge.net

Francois Romieu wrote:
[spin_lock_irqsave]
> While you are at it, flags is not needed in arm_{register/unregister} nor
> in arm_{get/set}_vuf: all these functions are issued in an irq always-enabled
> section.

Right. IOW, lots of this commit here can be reverted:
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=4a9949d7ac9e2bc51939f27b184be6e1bd99004e
(But in a separate patch, not in the bugfixing patch.)
-- 
Stefan Richter
-=====-=-==- =--= =--=-
http://arcgraph.de/sr/



