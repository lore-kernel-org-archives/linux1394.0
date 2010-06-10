Message-ID: <4C111442.7070803@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 18:35:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/16] firewire: add CSR NODE_IDS support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-6-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-6-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The NODE_IDS register, and especially its bus_id field, is quite
> useless because 1394.1 requires that the bus_id field always stays
> 0x3ff.  However, the 1394 specification requires this register on all
> transaction capable nodes, and the Base 1394 Test Suite tests for it,
> so we better implement it.

TA 2002005/1.0 (dated 2004-05-19) surely does not beat IEEE 1394.1-2004
(IEEE approved 2004-12-08, ANSI approved 2005-04-12).  Unfortunately,
IEEE 1394-2008 kept the old definition of NODE_IDS.bus_ID's read value
== last write.  Perhaps simply because nobody of the editors remembered
that NODE_IDS' definition has been revised after IEEE 1394-1995?

> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-transaction.c |   11 +++++++++++
>  drivers/firewire/core.h             |    1 +
>  drivers/firewire/ohci.c             |   20 ++++++++++++++++++++
>  3 files changed, 32 insertions(+), 0 deletions(-)
> 
> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
> index a4d8109..16ffa27 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -1023,6 +1023,17 @@ static void handle_registers(struct fw_card *card, struct fw_request *request,
>  		}
>  		break;
>  
> +	case CSR_NODE_IDS:
> +		if (tcode == TCODE_READ_QUADLET_REQUEST)
> +			*data = cpu_to_be32(card->driver->
> +					read_csr_reg(card, CSR_NODE_IDS));
> +		else if (tcode == TCODE_WRITE_QUADLET_REQUEST)
> +			card->driver->write_csr_reg(card, CSR_NODE_IDS,
> +						    be32_to_cpu(*data));
> +		else
> +			rcode = RCODE_TYPE_ERROR;
> +		break;

Or we could do

	case CSR_NODE_IDS: /* per 1394.1 clause 3.2.8 */
		if (tcode == TCODE_READ_QUADLET_REQUEST)
			*data = cpu_to_be32(card->node_id << 16);
		else if (tcode == TCODE_WRITE_QUADLET_REQUEST)
			;
		else
			rcode = RCODE_TYPE_ERROR;
		break;

and the fw-ohci part of the patch goes away.

But the solution that I prefer is:

Leave NODE_IDS unimplemented as long as IEEE 1394 and 1394.1 are not
revised to remove their conflict and as long as there is no revision of
one or both specs that make NODE_IDS do anything *useful*.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



