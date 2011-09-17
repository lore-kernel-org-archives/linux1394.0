Date: Sat, 17 Sep 2011 15:17:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] fireware: ohci: add no msi quirk for o2micro controller
Message-ID: <20110917151713.4eab6fb6@stein>
In-Reply-To: <1314758746-5254-1-git-send-email-ming.lei@canonical.com>
References: <1314758746-5254-1-git-send-email-ming.lei@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ming.lei@canonical.com
Cc: linux1394-devel@lists.sourceforge.net

On Aug 31 ming.lei@canonical.com wrote:
> From: Ming Lei <ming.lei@canonical.com>
> 
> This patch fixes the bug reported in the link below:
> 
> 	https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
> 
> Signed-off-by: Ming Lei <ming.lei@canonical.com>
> ---
>  drivers/firewire/ohci.c |    2 ++
>  1 files changed, 2 insertions(+), 0 deletions(-)
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index 57cd3a4..2ac8351 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -301,6 +301,8 @@ static const struct {
>  
>  	{PCI_VENDOR_ID_VIA, PCI_ANY_ID, PCI_ANY_ID,
>  		QUIRK_CYCLE_TIMER | QUIRK_NO_MSI},
> +	{PCI_VENDOR_ID_O2, PCI_ANY_ID, PCI_ANY_ID,
> +		QUIRK_NO_MSI},
>  };
>  
>  /* This overrides anything that was found in ohci_quirks[]. */

I have committed the patch locally (with an extended changelog) and am
currently looking into putting a repository on some public server, since
kernel.org is taking an indefinite time to come back into service.  Once I
got the repo published, I will send a pull request with this fix to Linus
immediately.

Thanks,
-- 
Stefan Richter
-=====-==-== =--= =---=
http://arcgraph.de/sr/



