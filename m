Message-ID: <53A13496.7050801@mail.de>
Date: Wed, 18 Jun 2014 08:41:26 +0200
From: Ralf <ralf.moder@mail.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] firewire: ohci: Fix config ROM update race
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>	<1394496601-30332-1-git-send-email-peter@hurleysoftware.com>
	<1394496601-30332-2-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1394496601-30332-2-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>, linux1394-devel@lists.sourceforge.net

Peter,

i have tested your patch on our test system with 29 firewire devices.
After about 200 attempts (power off / power on of the system) i have
unfortunately seen on one of the devices the endianess error in
OHCI1394_ConfigROMhdr register again. Maybe there is still a state in
which the two registers (OHCI1394_BusOptions and OHCI1394_ConfigROMhdr)
are written first in bus_reset_work() and then the chip write out the
two registers from the config rom memory? Of course it could also be a
hardware problem.

Regards,

Ralf

Am 11.03.2014 01:10, schrieb Peter Hurley:
> bus_reset_work mistakenly assumes if ohci_set_config_rom() has
> setup a next config rom, that the current bus reset reflects those
> changes. However, the current bus reset might be unrelated and
> the next config ROM address not yet written, in which case the
> the atomic config ROM update did not yet happen.
>
> Verify the config ROM address was changed before performing the
> remainder of the config ROM fixups. Special case resume from suspend
> where the config rom update reuses the old config rom address.
>
> In addition, fix the following confusing sequence where the current
> and next config rom addresses are compared and reloaded if equal.
>
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> ---
>  drivers/firewire/ohci.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index 7afe3df..1bfcb77 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2032,13 +2032,15 @@ static void bus_reset_work(struct work_struct *work)
>  	 * next_config_rom pointer so a new update can take place.
>  	 */
>  
> -	if (ohci->next_config_rom != NULL) {
> +	if (ohci->next_config_rom != NULL &&
> +	    (ohci->config_rom == ohci->next_config_rom ||
> +	     ohci->next_config_rom_bus == reg_read(ohci, OHCI1394_ConfigROMmap))) {
>  		if (ohci->next_config_rom != ohci->config_rom) {
>  			free_rom      = ohci->config_rom;
>  			free_rom_bus  = ohci->config_rom_bus;
> +			ohci->config_rom      = ohci->next_config_rom;
> +			ohci->config_rom_bus  = ohci->next_config_rom_bus;
>  		}
> -		ohci->config_rom      = ohci->next_config_rom;
> -		ohci->config_rom_bus  = ohci->next_config_rom_bus;
>  		ohci->next_config_rom = NULL;
>  
>  		/*




