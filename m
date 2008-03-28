Message-ID: <47ECB1F4.80306@s5r6.in-berlin.de>
Date: Fri, 28 Mar 2008 09:53:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] firewire: fw-ohci: make sure HCControl register
	LPS bit is set
References: <200803271758.54579.jwilson@redhat.com>
	<200803272352.28900.jwilson@redhat.com>
In-Reply-To: <200803272352.28900.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Of course, the card still isn't fully functional yet, but this gets it at
> least one tiny step closer...

What kind of problems remain?

> @@ -1390,6 +1390,8 @@ static int ohci_enable(struct fw_card *card, u32 *config_rom, size_t length)
>  {
>  	struct fw_ohci *ohci = fw_ohci(card);
>  	struct pci_dev *dev = to_pci_dev(card->device);
> +	u32 reg;

	u32 lps;

(See below.)

> +	int i;
>  
>  	if (software_reset(ohci)) {
>  		fw_error("Failed to reset ohci card.\n");
> @@ -1401,13 +1403,27 @@ static int ohci_enable(struct fw_card *card, u32 *config_rom, size_t 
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
> +
> +	for (reg = 0, i = 0; !reg && i < 3; i++) {
> +		msleep(50);
> +		reg = reg_read(ohci, OHCI1394_HCControlSet) &
> +			       OHCI1394_HCControl_LPS;
> +	}

s/reg/lps/

> +
> +	if (!(reg & OHCI1394_HCControl_LPS)) {

	if (!lps) {

> +		fw_error("Failed to set Link Power Status!\n");

Can we do without the exclamation mark?  :-)

> +		return -EIO;
> +	} else if (!(reg & OHCI1394_HCControl_postedWriteEnable)) {
> +		fw_error("Failed to enable posted writes!\n");
> +		return -EIO;
> +	}

I think we don't need the postedWriteEnable test.  IMO it's more of the
kind which we should only add if we get to know of a card which actually
fails to enable posted writes.  (Posted writes are merely an
optimization for usual devices; only PL3507 have been seen to get stuck
if sbp2's status FIFO isn't posted writes enabled.  Did you BTW know
that the number in PL3507's name denotes the number of methods to crash
this chip?)
-- 
Stefan Richter
-=====-==--- --== ===--
http://arcgraph.de/sr/



