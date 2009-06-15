Date: Mon, 15 Jun 2009 23:13:29 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Current IPv4 over 1394 patches
In-Reply-To: <4A3581D7.6000008@s5r6.in-berlin.de>
Message-ID: <tkrat.dbbf272a2c55f956@s5r6.in-berlin.de>
References: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
	<tkrat.f636497689539e14@s5r6.in-berlin.de>
	<4A355E6A.6070302@s5r6.in-berlin.de>
	<4A3581D7.6000008@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

I wrote:
> At the time when fwnet_remove springs into action, the card->driver was 
> already diverted from ohci to core-card's dummy driver whose .stop_iso 
> and .free_iso_context hooks are NULL.  I'll have a look whether we can 
> simply add empty hooks or have to do more for clean shutdown.

No, we have to allow for isochronous drivers to release resources
(buffers etc.), and for that we need the original driver's .stop_iso and
especially .free_iso_context.  I will send a patch in a minute.

With the patch, the following sequence works fine:
  - load drivers
  - use firewire-net for IPv4 traffic
  - modprobe -r firewire-ohci
  - modprobe -r firewire-net
  - repeat...

But there is now a different bug surfacing (presumably mine):
  - load drivers
  - use firewire-net for IPv4 traffic
  - modprobe -r firewire-ohci, but keep firewire-net loaded
  - modprobe firewire-ohci
  - WARNING [...] list_add corruption. prev->next should be next
    (ffffffffa01cd480), but was (null). (prev=ffff88006dda1ec0).
    Stack trace is:
    __list_add
    (...warn_slowpath stuff...)
    netdev_run_todo
    __list_add
    fwnet_probe

-- 
Stefan Richter
-=====-==--= -==- -====
http://arcgraph.de/sr/




