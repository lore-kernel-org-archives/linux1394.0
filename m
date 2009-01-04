Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <496002AF.1010902@s5r6.in-berlin.de>
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
	<1230884541.21144.376.camel@localhost.localdomain>
	<495DF776.4020003@s5r6.in-berlin.de>
	<1231021063.21144.449.camel@localhost.localdomain>
	<496002AF.1010902@s5r6.in-berlin.de>
Date: Sat, 03 Jan 2009 21:34:19 -0800
Message-Id: <1231047259.21144.456.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2009-01-04 at 01:28 +0100, Stefan Richter wrote:
> Is there still a feature on your wishlist to set large transaction
> timeouts per request or per device?  (To avoid timeouts of outbound
> transactions, accompanied by later "unsolicited responses".)
> 
> Easiest for me would be (a) to set this globally for all outbound
> transactions to any node on the bus, and (b) through a write request to
> the local node's Split_Timeout CSR... which would require write access
> to its device file.  But at least this will be implemented eventually
> anyway, for sake of compliance with the 1394 spec and to match the same
> feature in the ieee1394 core which ffado already uses.

Doing it globally would be fine I think.  I see these timeouts so
rarely, and only for misbehaved cameras, so having per-transaction
timeouts is probably not worth the effort.

There is one limitation with the current stack:  If you do a transaction
once every 50ms, they will _never_ timeout because the timer keeps
getting postponed.  I'm not sure how big a deal that is, but I can
imagine there might be applications out there that do transactions
continuously (libdc1394 is not one of them).

-David




