Message-ID: <4BC58890.5000409@s5r6.in-berlin.de>
Date: Wed, 14 Apr 2010 11:19:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: add more symbols for node capability bits
References: <4BC570CE.90008@ladisch.de>
In-Reply-To: <4BC570CE.90008@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Instead of using a magic number, use symbols for the bits in the node
> capabilities key.  Also add comments for these and the bus information
> block bits, and rename IMC to its actual name, IRMC.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> 
> --- alsa.orig/alsa-kernel/drivers/firewire/core-card.c
> +++ alsa/alsa-kernel/drivers/firewire/core-card.c

For future patch postings:
  - take care to post a -p1 patch
  - please always include a diffstat, onless it's a one- or two-liner

[...]
> +/* implemented bits in the CSR STATUS_CLEAR/SET registers */
> +#define NODE_CAP_INIT		(1 <<  0) /* state=initializing */
> +#define NODE_CAP_DED		(1 <<  1) /* state=dead */
> +#define NODE_CAP_OFF		(1 <<  2) /* off */
> +#define NODE_CAP_ATN		(1 <<  3) /* atn */
> +#define NODE_CAP_ELO		(1 <<  4) /* elog */
> +#define NODE_CAP_DRQ		(1 <<  6) /* dreq */
> +#define NODE_CAP_LST		(1 <<  7) /* lost */
> +/* addressing */
> +#define NODE_CAP_FIX		(1 <<  8) /* fixed addressing mode */
> +#define NODE_CAP_64		(1 <<  9) /* 64-bit addressing mode */
> +#define NODE_CAP_PRV		(1 << 10) /* has private space FFFFExxxxxxx */
> +/* implemented CSR registers */
> +#define NODE_CAP_BAS		(1 << 11) /* TEST_START/STATUS */
> +#define NODE_CAP_EXT		(1 << 12) /* ARGUMENT */
> +#define NODE_CAP_INT		(1 << 13) /* INTERRUPT_TARGET/MASK */
> +#define NODE_CAP_MS		(1 << 14) /* MESSAGE_REQUEST/RESPONSE */
> +#define NODE_CAP_SPT		(1 << 15) /* SPLIT_TIMEOUT */
>  
>  static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
>  {
> @@ -97,12 +117,16 @@ static void generate_config_rom(struct f
[...]
>  	/* Generate root directory. */
> -	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
> +	config_rom[6] = cpu_to_be32(
> +		(CSR_NODE_CAPABILITIES << 24) |
> +		NODE_CAP_DRQ | NODE_CAP_LST |
> +		NODE_CAP_FIX | NODE_CAP_64 |
> +		NODE_CAP_SPT);
>  	i = 7;
>  	j = 7 + descriptor_count;

This part of the patch is not worth it.  All IEEE 1394 compliant nodes
with general ROM feature this exact Node Capabilities entry.  Its an
IEEE 1212 thing that is specialized by IEEE 1394.  Nobody cares for what
the individual IEEE 1212 bits mean. Kristian's terse code is more adequate.

On the other part of the patch:  IMC->IRMC --- well, right.
+comments --- You comments on some of the bus info block fields but not
others.  Why?  (Since it is all specified in an openly available
standard, these comments are IMO not really necessary.)
-- 
Stefan Richter
-=====-==-=- -=-- -===-
http://arcgraph.de/sr/



