Date: Sun, 2 Mar 2014 10:48:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/5] firewire: core: Fix spinlock flavor in
	fw_core_handle_bus_reset()
Message-ID: <20140302104849.5a1bc8c2@stein>
In-Reply-To: <20140225015430.7b4529fa@stein>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
	<1393278115-4269-5-git-send-email-peter@hurleysoftware.com>
	<20140225015430.7b4529fa@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

On Feb 25 Stefan Richter wrote:
> On Feb 24 Peter Hurley wrote:
> > The lone caller of fw_core_handle_bus_reset(), bus_reset_work(),
> > calls from workqueue worker context; thus the interrupt state is
> > known to be on, and the interrupt state need not be saved and restored.
> > 
> > Use spin_lock_irq()/spin_unlock_irq().
> 
> OK.

Actually not OK in one aspect:  The title shouldn't carry the term "fix".
Perhaps "No need to save irq flags in bus reset handler" or something
along these lines.  (While throwing out obsolete code is indeed a fix of
some sort, its positive effect is so minor that it should not advertise
itself as a fix in a shortlog.)
-- 
Stefan Richter
-=====-====- --== ---=-
http://arcgraph.de/sr/



