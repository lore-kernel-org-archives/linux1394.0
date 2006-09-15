Message-ID: <450ADDF9.9030508@s5r6.in-berlin.de>
Date: Fri, 15 Sep 2006 19:08:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: raw1394: arm functions slept in atomic context
References: <tkrat.c06162a76410396f@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c06162a76410396f@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Sleeping functions like copy_to_user were accessed inside spinlocks in
> raw1394's arm_register, arm_unregister, arm_get_buf, arm_set_buf.

BTW, these functions and the other ARM handlers in raw1394 are almost
entirely enclosed into spinlock_irqsave. There _may_ be room to minimize
the lock-protected regions. I haven't looked closely at the locking in
the iso parts and transaction parts of raw1394.
-- 
Stefan Richter
-=====-=-==- =--= -====
http://arcgraph.de/sr/



