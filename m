Date: Sun, 2 Mar 2014 13:35:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/5] firewire: core: Fix spinlock flavor in
	fw_core_handle_bus_reset()
Message-ID: <20140302133559.7f6b0686@stein>
In-Reply-To: <53131F37.6090004@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
	<1393278115-4269-5-git-send-email-peter@hurleysoftware.com>
	<20140225015430.7b4529fa@stein> <20140302104849.5a1bc8c2@stein>
	<53131F37.6090004@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 02 Peter Hurley wrote:
> On 03/02/2014 04:48 AM, Stefan Richter wrote:
> > The title shouldn't carry the term "fix".
> > Perhaps "No need to save irq flags in bus reset handler" or something
> > along these lines.
[...]
> Will redo.

No need to resend just for this, unless you come up with an even better
wording than mine.
-- 
Stefan Richter
-=====-====- --== ---=-
http://arcgraph.de/sr/



