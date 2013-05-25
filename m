Date: Sat, 25 May 2013 11:24:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Put bus_reset_work into it's own workqueue.
Message-ID: <20130525112442.27b0787b@stein>
In-Reply-To: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
References: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, stable@kernel.org

On May 25 Stephan Gatzka wrote:
> This is necessary to ensure forward progress in case of memory pressure.
> Otherwise, if work is switched to a rescuer thread, deadlock might
> occur.
> 
> Cc: stable@kernel.org
> Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>

It is not useful to post the patch on the stable@kernel.org mailinglist
before it was pulled into the mainline.

I will send some comments on the patch, but off the stable list.
-- 
Stefan Richter
-=====-===-= -=-= ==--=
http://arcgraph.de/sr/



