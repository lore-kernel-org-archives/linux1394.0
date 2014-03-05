Message-ID: <53173618.6070105@hurleysoftware.com>
Date: Wed, 05 Mar 2014 09:35:04 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: fix probe failure with Agere/LSI
	controllers
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>
	<20140302144403.35bd35bd@stein>
In-Reply-To: <20140302144403.35bd35bd@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

On 03/02/2014 08:44 AM, Stefan Richter wrote:
> Since commit bd972688eb24
> "firewire: ohci: Fix 'failed to read phy reg' on FW643 rev8",
> there is a high chance that firewire-ohci fails to initialize any
> LSI née Agere controller.
> https://bugzilla.kernel.org/show_bug.cgi?id=65151
>
> Peter Hurley points out the reason:  IEEE 1394a:2000 clause 5A.1 (or
> IEEE 1394:2008 clause 17.2.1) say:  "The PHY shall insure that no more
> than 10 ms elapse from the reassertion of LPS until the interface is
> reset.  The link shall not assert LReq until the reset is complete."
> In other words, the link needs to give the PHY at least 10 ms to get
> the interface operational.
>
> With just the msleep(1) in bd972688eb24, the first read_phy_reg()
> during ohci_enable() may happen before the phy-link interface reset was
> finished, and fail.  Due to the high variability of msleep(n) with small
> n, this failure was not fully reproducible, and not apparent at all with
> low CONFIG_HZ setting.
>
> On the other hand, with msleep(50) like before bd972688eb24, the first
> read_phy_reg() during ohci_enable() would happen too late for at least
> some revisions of Agere controllers.
>
> Reported-by: Mikhail Gavrilov
> Reported-by: Jay Fenlason <fenlason@redhat.com>
> Reported-by: Clemens Ladisch <clemens@ladisch.de>
> Reported-by: Peter Hurley <peter@hurleysoftware.com>
> Cc: stable@vger.kernel.org # v3.10+
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> Briefly tested with my FW643e card which was never affected by the
> regression nor by the issue which bd972688eb24 was to address, and
> tested a dozen times with my Mac mini with FW323 which was affected by
> the regression with roughly 25% probability.
>
> I tested only the probe path after cold boot and warm boot, but not the
> PM resume path.
>
> Peter, please have a look whether this is adequate as a -stable fix before
> your more extensive rework, and whether I got the changelog right.

Stefan,

I'm sorry but I can no longer reproduce the phy failure on the FW643e rev 8
(phy rev b), so I have no way to test this fix for that failure.

I have not updated the BIOS nor changed any hardware on the test machine,
yet vanilla 3.8 boots without the failure.

I compared the boot log of the failure with the most recent 3.8 boot log
and discovered that:
1) one more DMA zone page has been marked reserved in the non-failing log
    (but no indication of which one), and
2) in the failing log, the DMA32 address region 0xf0000000-0xfdffffff is
    heavily used for BIOS-mapped device BARs, which allows system RAM to
    be mapped up to 0xcfe0abff;
    but in the non-failing log, only a 1k BAR in the 0xf0000000-0xfdffffff
    window has been assigned by BIOS; the other BARs have been assigned
    to the 0xd0000000-0xdfffffff window, which pushes down the system RAM
    mapping to 0xbfe0abff.

I can find no reason why BIOS is no longer assigning BARs in the
0xf0000000-0xfdffffff window, nor why an extra DMA zone page is now
reserved. BIOS is responsible for this change because the E820 map already
reflects these changes at boot.

I don't have a /proc/iomem from the failure case but I'm not sure that
would really help.

At the time the failure was occurring, I know that I tried
1) reseating the adapter multiple times
2) using different PCIe slots
3) removing other PCIe adapters
4) etc.

Now, I've tried these same steps to try to reproduce the failure
without success.

I can confirm that this fixes the FW323 regression but please read my
code comments below regarding that.

>   drivers/firewire/ohci.c |   10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
>
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2309,13 +2309,17 @@ static int ohci_enable(struct fw_card *c
>   		  OHCI1394_HCControl_postedWriteEnable);
>   	flush_writes(ohci);
>
> -	if (!(ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT))
> +	if (ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT)
> +		usleep_range(12500, 15000);
> +	else
>   		msleep(50);

How about just removing the quirk and only waiting the
12.5ms~15ms for all devices?

Or removing the quirk and only msleep(50) all devices?

>
> -	for (lps = 0, i = 0; !lps && i < 150; i++) {
> -		msleep(1);
> +	for (i = 0; i < 150; i++) {
>   		lps = reg_read(ohci, OHCI1394_HCControlSet) &
>   		      OHCI1394_HCControl_LPS;
> +		if (lps)
> +			break;
> +		usleep_range(1000, 1500);

Ok.

>   	}
>
>   	if (!lps) {
>

Regards,
Peter Hurley



