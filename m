Date: Mon, 2 May 2011 23:55:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fix for broken configrom updates in quick succession
Message-ID: <20110502235510.657e622f@stein>
In-Reply-To: <185B5CA1-FFD3-4008-B61D-1EC9C4796C5E@mhlabs.com>
References: <185B5CA1-FFD3-4008-B61D-1EC9C4796C5E@mhlabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 02 B.J. Buchalter wrote:
> Current implementation of ohci_set_config_rom() uses a deferred
> bus reset via fw_schedule_bus_reset(). If clients add multiple
> unit descriptors to the config_rom in quick succession, the
> deferred bus reset may not have fired before succeeding update
> requests have come in. This can lead to an incorrect partial
> update of the config_rom for both addition and removal of
> config_rom descriptors, as the ohci_set_config_rom() routine
> will return -EBUSY if a previous pending update has not been
> completed yet; the requested update just gets dropped on the floor.
> 
> This patch recognizes that the "in-flight" update can be modified
> until it has been processed by the bus-reset, and the locking
> in the bus_reset_tasklet ensures that the update is done atomically
> with respect to modifications made by ohci_set_config_rom(). The
> -EBUSY error case is simply removed.
> 
> Signed-off-by: Benjamin Buchalter <bj@mhlabs.com>

Thanks.  Committed to linux1394-2.6.git, 'fixes' branch.

> ---
>  drivers/firewire/ohci.c |   50 ++++++++++++++++++++++++++++++----------------
>  1 files changed, 32 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index e3c8b60..79615a0 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -1973,8 +1973,7 @@ static int ohci_set_config_rom(struct fw_card *card,
>  {
>  	struct fw_ohci *ohci;
>  	unsigned long flags;
> -	int ret = -EBUSY;
> -	__be32 *next_config_rom;
> +	__be32 *next_config_rom = NULL;
>  	dma_addr_t uninitialized_var(next_config_rom_bus);
>  
>  	ohci = fw_ohci(card);
[...]

The NULL initialization looked superfluous, so I removed it.  I also
tampered with some whitespace formatting before commit.
-- 
Stefan Richter
-=====-==-== -=-= ---=-
http://arcgraph.de/sr/



