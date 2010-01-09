Message-ID: <4B489E14.1090509@s5r6.in-berlin.de>
Date: Sat, 09 Jan 2010 16:17:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: OHCI PME events from D3?
References: <20100108185956.GA3732@srcf.ucam.org>
	<4B488D13.80008@s5r6.in-berlin.de>
In-Reply-To: <4B488D13.80008@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Matthew Garrett wrote:
>> I'm trying to add runtime power management support to the ohci driver. 
>> However, when I enable PME generation and put the chip into D3, I don't 
>> get a PME generated when I attach a device to the port.
[...]
>   - In D2 (optional), D3_Vaux (optional), or D3_hot state (mandatory),
>     only a LinkOn indication from the 1394 PHY sets PME_STS.
[...]
> reception of a "Link on" packet by a PHY with matching node ID
> triggers a LinkOn signal at the PHY--link interface.
> 
> Hence, wake up from D3 depends on another node on the bus implementing a
> bus manager
[...]
> A majority of FireWire devices [...] do not implement bus manager

PS:  This is what I wanted to say.  Mere plug-in or similar activity on
the 1394 bus is not an occasion at which a 1394 OHCI in D3_hot generates
PMEs.  One of the remote nodes would actively have to send a special
packet, but in practice, 99.99% of all nodes don't do so.
-- 
Stefan Richter
-=====-==-=- ---= -=--=
http://arcgraph.de/sr/



