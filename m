Date: Sun, 8 May 2011 19:01:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: optimize iso queueing by setting wake only after the last
	packet (was Re: Looping Isoch Programs?)
Message-ID: <20110508190115.3af2faeb@stein>
In-Reply-To: <4DBE5E64.4060004@ladisch.de>
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
	<4DBA6B9F.4090807@ladisch.de> <4DBE5E64.4060004@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 02 Clemens Ladisch wrote:
> When queueing iso packets, the run time is dominated by the two
> MMIO accesses that set the DMA context's wake bit.  Because most
> drivers submit packets in batches, we can save much time by
> removing all but the last wakeup.

libdc1394 benefits from this too, but I haven't attempted to measure
the effect yet.  Besides, removing waste of CPU time in tasklet context
as in case of the kernel drivers is of course always welcome.

[...]
> ---
>  drivers/firewire/core-card.c            |    5 +++++
>  drivers/firewire/core-cdev.c            |    1 +
>  drivers/firewire/core-iso.c             |    6 ++++++
>  drivers/firewire/core.h                 |    2 ++
>  drivers/firewire/net.c                  |    4 +++-
>  drivers/firewire/ohci.c                 |   19 +++++++++++++++----
>  drivers/media/dvb/firewire/firedtv-fw.c |    1 +
>  include/linux/firewire.h                |    1 +
>  sound/firewire/amdtp.c                  |    1 +
>  9 files changed, 35 insertions(+), 5 deletions(-)
> 
> (isight_packet() needs to be adjusted too)

What do you prefer:  This to be committed now, and sound/firewire/isight.c
changed later as part of a merge commit that pulls this from the 1394
tree or Linus' tree into the alsa tree?  Or the API change done later after
snd-isight was merged into the mainline?
-- 
Stefan Richter
-=====-==-== -=-= -=---
http://arcgraph.de/sr/



