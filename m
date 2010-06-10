Message-ID: <4C10FC6F.6020508@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 16:53:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 03/16] firewire: core: add CSR STATE_CLEAR/STATE_SET
	support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-4-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-4-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The state registers are zero and read-only in this implementation, so
> they are not of much use.  However, the specification requires that they
> are present for transaction capable nodes,

"The spec requires it" is a weak argument.  If a spec requires useless
gunk, then the /spec/ is flawed, not implementations that omit such
parts of a spec.

> and the Base 1394 Test Suite
> tests for them, so we better implement them.

This too, especially since nobody complained yet.  However, it could be
that the kind of Linux users who might be interested in Linux passing
that suite (developers/ vendors of embedded devices perhaps) may not be
the most vocal ones on mailinglists.

> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-transaction.c |   44 +++++++++++++++++++++++++++++++++++
>  1 files changed, 44 insertions(+), 0 deletions(-)
> 
> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
> index f33a629..6971400 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -969,6 +969,30 @@ static const struct fw_address_region registers_region =
>  	{ .start = CSR_REGISTER_BASE,
>  	  .end   = CSR_REGISTER_BASE | CSR_CONFIG_ROM, };
>  
> +static u32 read_state_register(struct fw_card *card)
> +{
> +	/*
> +	 * Fixed bits (IEEE 1394-2008 8.3.2.2.1):
> +	 * Bits 0-1 (state) always read 00=running.
> +	 * Bits 2,3 (off, atn) are not implemented as per the spec.
> +	 * Bit 4 (elog) is not implemented because there is no error log.
> +	 * Bit 6 (dreq) cannot be set.  It is intended to "disable requests
> +	 *      from unreliable nodes"; however, IEEE 1212 states that devices
> +	 *      may "clear their own dreq bit when it has been improperly set".
> +	 *      Our implementation might be seen as an improperly extensive
> +	 *      interpretation of "improperly", but the 1212-2001 revision
> +	 *      dropped this bit altogether, so we're in the clear.  :o)

1212-2001 is what really counts; -1994 is largely irrelevant (and a fine
example of a spec with the occasional useless bit in it).

> +	 * Bit 7 (lost) always reads 0 because a power reset has never occurred
> +	 *      during normal operation.
> +	 * Bit 9 (linkoff) is not implemented because the PC is not powered
> +	 *      from the FireWire cable.
> +	 * Bit 15 (gone) always reads 0.  It must be set at a power/command/bus
> +	 *      reset, but then cleared when the units are ready again, which
> +	 *      happens immediately for us.
> +	 */
> +	return 0;
> +}

I appreciate the write-up, but it is quite a lot of text considering
what little relevance these registers bear.  The SCM changelog is also
available as a place to explain why something is implemented in a
certain way.  Obscure and irrelevant things don't warrant inline
comments, IMO.  However, I don't ask you to redo the series; I will
simply look at the end result (if I apply it) and will send
de-verbosifying patches then.

> +
>  static void handle_registers(struct fw_card *card, struct fw_request *request,
>  		int tcode, int destination, int source, int generation,
>  		int speed, unsigned long long offset,
> @@ -979,6 +1003,26 @@ static void handle_registers(struct fw_card *card, struct fw_request *request,
>  	int rcode = RCODE_COMPLETE;
>  
>  	switch (reg) {
> +	case CSR_STATE_CLEAR:
> +		if (tcode == TCODE_READ_QUADLET_REQUEST) {
> +			*data = cpu_to_be32(read_state_register(card));
> +		} else if (tcode == TCODE_WRITE_QUADLET_REQUEST) {
> +		} else {
> +			rcode = RCODE_TYPE_ERROR;
> +		}
> +		break;
> +
> +	case CSR_STATE_SET:
> +		if (tcode == TCODE_READ_QUADLET_REQUEST) {
> +			*data = cpu_to_be32(read_state_register(card));
> +		} else if (tcode == TCODE_WRITE_QUADLET_REQUEST) {
> +			/* FIXME: implement cmstr */
> +			/* FIXME: implement abdicate */
> +		} else {
> +			rcode = RCODE_TYPE_ERROR;
> +		}
> +		break;

At this point, this code should really only look like this:

	case CSR_STATE_CLEAR:
	case CSR_STATE_SET:
		if (tcode == TCODE_READ_QUADLET_REQUEST)
			*data = cpu_to_be32(0);
		else if (tcode == TCODE_WRITE_QUADLET_REQUEST)
			; /* ignored for now */
		else
			rcode = RCODE_TYPE_ERROR;
		break;

But OK, you have follow-up patches that make these switch cases do a
little bit more.

> +
>  	case CSR_CYCLE_TIME:
>  		if (TCODE_IS_READ_REQUEST(tcode) && length == 4)
>  			*data = cpu_to_be32(card->driver->get_cycle_time(card));


-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



