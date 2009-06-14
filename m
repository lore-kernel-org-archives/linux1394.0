Message-ID: <4A3581D7.6000008@s5r6.in-berlin.de>
Date: Mon, 15 Jun 2009 01:03:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Current IPv4 over 1394 patches
References: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
	<tkrat.f636497689539e14@s5r6.in-berlin.de>
	<4A355E6A.6070302@s5r6.in-berlin.de>
In-Reply-To: <4A355E6A.6070302@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> modprobe -r firewire-ohci crashes in fwnet_remove if attempted with 
> firewire-net inserted and the interface brought up earlier (or rather in 
> fwnet_remove -> fw_iso_context_stop,

At the time when fwnet_remove springs into action, the card->driver was 
already diverted from ohci to core-card's dummy driver whose .stop_iso 
and .free_iso_context hooks are NULL.  I'll have a look whether we can 
simply add empty hooks or have to do more for clean shutdown.
-- 
Stefan Richter
-=====-==--= -==- -====
http://arcgraph.de/sr/



