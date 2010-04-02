Message-ID: <4BB5E7F9.8010905@s5r6.in-berlin.de>
Date: Fri, 02 Apr 2010 14:50:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 10935] fw-ohci: ALi M52xx unsupported
References: <4B12B850.2060406@s5r6.in-berlin.de>
	<tkrat.17d80b4c2c0b9982@s5r6.in-berlin.de>
	<tkrat.4a09663de4263a4d@s5r6.in-berlin.de>
In-Reply-To: <tkrat.4a09663de4263a4d@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugzilla-daemon@bugzilla.kernel.org

Stefan Richter wrote on 2010-01-12:
> And the following patch which makes PHY register writes block until the
> link issued the write to the PHY (like ohci1394 does) does *not* help
> either.
> ---
>  drivers/firewire/ohci.c |   54 ++++++++++++++++++++++++++++++----------
>  1 file changed, 40 insertions(+), 14 deletions(-)
[...]
> +static int phy_reg_write(const struct fw_ohci *ohci, int addr, u32 val)
> +{
> +	int i;
>  
> -	old = OHCI1394_PhyControl_ReadData(val);
> -	old = (old & ~clear_bits) | set_bits;
>  	reg_write(ohci, OHCI1394_PhyControl,
> -		  OHCI1394_PhyControl_Write(addr, old));
> +		  OHCI1394_PhyControl_Write(addr, val));
> +	for (i = 0; i < 100; i++) {
> +		val = reg_read(ohci, OHCI1394_PhyControl);
> +		if (val & OHCI1394_PhyControl_WriteDone)
> +			return 0;
[...]

There was a mistake here because OHCI1394_PhyControl_WriteDone =
0x00004000 is misnamed.  The test should have been

		if (!(val & 0x00004000))
			return 0;

I retried with this one fixed, but my M5271 card still does not work.
IOW I am still in the dark about the cause of this bug.
-- 
Stefan Richter
-=====-==-=- -=-- ---=-
http://arcgraph.de/sr/



