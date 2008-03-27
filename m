Message-ID: <47EC2007.7060505@s5r6.in-berlin.de>
Date: Thu, 27 Mar 2008 23:30:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers
	due to	slow SClk init
References: <200803271758.54579.jwilson@redhat.com>
In-Reply-To: <200803271758.54579.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> I've now witnessed multiple occasions where one of my controllers (a very
> poorly working JMicron PCIe card) fails to get its registers properly set
> up in ohci_enable(), apparently due to an occasionally very slow to
> initiate SClk.
[...]
> --- a/drivers/firewire/fw-ohci.c
> +++ b/drivers/firewire/fw-ohci.c
> @@ -1390,6 +1390,8 @@ static int ohci_enable(struct fw_card *card, u32 *config_rom, size_t length)
>  {
>  	struct fw_ohci *ohci = fw_ohci(card);
>  	struct pci_dev *dev = to_pci_dev(card->device);
> +	u32 reg = 0;
> +	int attempts = 0;

for (reg = 0, attempts = 0; ...; attempts++) {
	...
}

is a handy language construct for loops of this kind. :-)

>  	if (software_reset(ohci)) {
>  		fw_error("Failed to reset ohci card.\n");
> @@ -1401,16 +1403,26 @@ static int ohci_enable(struct fw_card *card, u32 *config_rom, size_t 
> length)
>  	 * most of the registers.  In fact, on some cards (ALI M5251),
>  	 * accessing registers in the SClk domain without LPS enabled
>  	 * will lock up the machine.  Wait 50msec to make sure we have
> -	 * full link enabled.
> +	 * full link enabled.  However, with some cards (well, at least
> +	 * a JMicron PCIe card), we have to try again sometimes.
>  	 */
>  	reg_write(ohci, OHCI1394_HCControlSet,
>  		  OHCI1394_HCControl_LPS |
>  		  OHCI1394_HCControl_postedWriteEnable);
>  	flush_writes(ohci);
> -	msleep(50);
>  
> -	reg_write(ohci, OHCI1394_HCControlClear,
> -		  OHCI1394_HCControl_noByteSwapData);
> +	while (!reg && attempts < 3) {
> +		msleep(50);
> +		reg_write(ohci, OHCI1394_HCControlClear,
> +			  OHCI1394_HCControl_noByteSwapData);
> +		reg = reg_read(ohci, OHCI1394_HCControlSet);
> +		attempts++;
> +	}

Instead of !reg (or reg == 0), we may rather want to test for !(reg & 
(OHCI1394_HCControl_LPS | OHCI1394_HCControl_postedWriteEnable)) or just 
OHCI1394_HCControl_LPS or something like that.  OHCI 1.1. table 5-12 
says that the hardware reset value of several of the bits can be 1.

Why is noByteSwapData being cleared in the loop rather than after or before?

> +
> +	if (!reg) {
> +		fw_error("Failed to set HCControl register!\n");
> +		return -EIO;
> +	}
>  
>  	reg_write(ohci, OHCI1394_LinkControlSet,
>  		  OHCI1394_LinkControl_rcvSelfID |
> 

-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



