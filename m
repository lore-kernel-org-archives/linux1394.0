Date: Sat, 12 Mar 2011 19:56:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: increase default SPLIT_TIMEOUT value
Message-ID: <20110312195656.5609c16d@stein>
In-Reply-To: <4D74B19B.4030707@ladisch.de>
References: <4D74B19B.4030707@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 07 Clemens Ladisch wrote:
> The SPLIT_TIMEOUT mechanism is intended to detect requests that somehow
> got lost.  However, when the timeout value is too low, transactions that
> could have been completed successfully will be cancelled.  Furthermore,
> there are chips whose firmwares ignore the configured split timeout and
> send late split response; known examples are the DM1x00 (BeBoB), TCD22x0
> (DICE),

Oh, DICE too?

> and certain versions of the OXUF936QSE.

Some /firmwares/ that run on 936QSE, to be super exact.

> This patch changes the default timeout to two seconds, which happens to
> be the default on other OSes, too.

Hmm, Windows XP SP3 and Mac OS X 10.4.11 both do not allow to read
Split_Timeout_Hi or _Lo.

Focusrite Saffire PRO 24 has this:  Hi = 1, Lo = 1600 << 19, i.e. 1200 ms

Terratec Phase X24FW, Digital Everywhere FireDTV, and Apple iSight have the
default Hi = 0 and Lo = 800 << 19, i.e. 100 ms.  Unibrain Fire-i has Hi =
0 and Lo = 0, i.e. responds even before you thought of a request. :-)

> Actual lost requests are extremely rare, so there should be no practical
> downside to increasing the split timeout even on devices that work
> correctly.

The kernel can cope with huge transaction time-outs since concurrency
managed workqueues were added.  Userspace might not be entirely prepared
for that; but I agree that this looks more like a theoretical issue than a
real one.

Still, there are alternatives.
  - firewire-sbp2 ignores 1394 transaction timeouts and relies on SCSI
    transaction timeout instead.
  - FFADO sets the local node's Split_Timeout (if it was granted
    permission to access the local node).
An in-kernel BeBoB or DICE driver could do something along those lines too.

Clemens, do you have more details on which OSs do use 2 seconds timeout?

Does anybody else here on the list have a comment?  The patch seems
sensible to me but I may be missing something.

> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-card.c |   16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
> 
> --- a/drivers/firewire/core-card.c
> +++ b/drivers/firewire/core-card.c
> @@ -75,6 +75,13 @@ static size_t config_rom_length = 1 + 4
>  #define BIB_IRMC		((1) << 31)
>  #define NODE_CAPABILITIES	0x0c0083c0 /* per IEEE 1394 clause 8.3.2.6.5.2 */
>  
> +/*
> + * IEEE-1394 specifies a default SPLIT_TIMEOUT value of 800 cycles (100 ms),
> + * but we have to make it longer because there are many devices whose firmware
> + * is just too slow for that.
> + */
> +#define DEFAULT_SPLIT_TIMEOUT	(2 * 8000)
> +
>  #define CANON_OUI		0x000085
>  
>  static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
> @@ -512,10 +519,11 @@ void fw_card_initialize(struct fw_card *
>  	card->device = device;
>  	card->current_tlabel = 0;
>  	card->tlabel_mask = 0;
> -	card->split_timeout_hi = 0;
> -	card->split_timeout_lo = 800 << 19;
> -	card->split_timeout_cycles = 800;
> -	card->split_timeout_jiffies = DIV_ROUND_UP(HZ, 10);
> +	card->split_timeout_hi = DEFAULT_SPLIT_TIMEOUT / 8000;
> +	card->split_timeout_lo = (DEFAULT_SPLIT_TIMEOUT % 8000) << 19;
> +	card->split_timeout_cycles = DEFAULT_SPLIT_TIMEOUT;
> +	card->split_timeout_jiffies =
> +			DIV_ROUND_UP(DEFAULT_SPLIT_TIMEOUT * HZ, 8000);
>  	card->color = 0;
>  	card->broadcast_channel = BROADCAST_CHANNEL_INITIAL;
>  
-- 
Stefan Richter
-=====-==-== --== -==--
http://arcgraph.de/sr/



