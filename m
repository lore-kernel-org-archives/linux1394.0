Message-ID: <49A438FD.9090601@s5r6.in-berlin.de>
Date: Tue, 24 Feb 2009 19:14:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: broadcast channel support
References: <20090223205934.GB8946@redhat.com>
In-Reply-To: <20090223205934.GB8946@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote on 2009-02-23:
>  broadcast/drivers/firewire/fw-device.c |    3 
>  drivers/firewire/fw-card.c             |  172 +++++++++++++++++++++++++++++++--
>  drivers/firewire/fw-transaction.h      |    8 +
>  3 files changed, 177 insertions(+), 6 deletions(-)
> 
> --
> This patch adds the ISO broadcast channel support that is required of a
> 1394a IRM.  In specific, if the local device the IRM, it allocates ISO
> channel 31 and sets the broadcast channel register of all devices on the
> local bus to BROADCAST_CHANNEL_INITIAL | BROADCAST_CHANNEL_VALID to indicate
> that channel 31 can be use for broadcast messages.
> 
> One minor complication is that on startup the local device may become IRM
> before all the devices on the bus have been enumerated by the stack.  Therefore
> we have to keep a "the local device is IRM" flag and possibly set the
> broadcast channel register of new devices at enumeration time.

Thanks again Jay.

I do have some ideas though to bring the line count down.  Have to test
those ideas.
-- 
Stefan Richter
-=====-==--= --=- ==---
http://arcgraph.de/sr/



