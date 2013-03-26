Date: Tue, 26 Mar 2013 20:08:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] firewire: Alias dev_* log functions
Message-ID: <20130326200817.32f714c9@stein>
In-Reply-To: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
References: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 26 Peter Hurley wrote:
> Convert dev_xxxx(ohci->card.device, ...) log functions to
> ohci_xxxx(ohci, ...).
> 
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>

You describe what you do but not why you do it.

Is it because you can save one code line in some instances of dev_...
calls?

On the other hand, I can see one downside to this:  Readers who do not
read drivers/firewire/ohci.c every other week know what dev_notice() is
but may have to look up what ohci_notice() is.
-- 
Stefan Richter
-=====-===-= --== ==-=-
http://arcgraph.de/sr/



