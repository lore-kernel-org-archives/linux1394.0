Message-ID: <48D113A6.3060908@s5r6.in-berlin.de>
Date: Wed, 17 Sep 2008 16:26:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>	<48CB7A60.3080506@s5r6.in-berlin.de>	<1221325864.3323.3.camel@pisces.mit.edu>	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>	<1221348310.3323.20.camel@pisces.mit.edu>	<48CCCDEB.2080405@s5r6.in-berlin.de>	<1221451728.3323.50.camel@pisces.mit.edu>	<48CF6C19.2030304@s5r6.in-berlin.de>
	<20080917122339.2755.qmail@stuge.se>
	<48D10A3E.80506@s5r6.in-berlin.de>
In-Reply-To: <48D10A3E.80506@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> OHCI-1394 v1.0 offers two different isochronous receive DMA modes:
> 
>   - Packet-per-buffer
...
>   - Buffer-fill
...
> OHCI-1394 v1.1 added dual-buffer mode:
> 
>   - Dual-buffer DMA programs are similar to buffer-fill DMA, except
>     that the descriptors provide pointers to two buffers.
...
> The obvious benefit of dual-buffer mode is that protocol- or 
> format-specific packet headers can be separated from the actual payload 
> of each packet.
...
> Packet-per-buffer mode differs from the other two modes as there will be 
> gaps in memory after each packet (unless the buffer sizes were chosen 
> according to packet sizes, which is impossible with stream formats with 
> variable packet sizes).

PS:
Juju's firewire-ohci initially only implemented dual-buffer because of 
its benefits.  It became painfully clear that perhaps half of all 
presently used controllers, maybe even about half of all currently newly 
sold controllers¹, are limited to OHCI 1.0 modes.  Hence an emulation of 
dual-buffer mode was written by means of packet-per-buffer mode.

It is impossible to emulate dual-buffer mode by buffer-fill mode if the 
packet size is unknown or variable.

So, if the packet size is unknown or variable, OHCI 1.0 controllers can 
do only *one* of the two:
   - set headers aside,
   - concatenate packets,
but not both.

¹)  And the irony is that newly sold OHCI 1.0 controllers are almost all 
OHCI 1.1 controllers which the card manufacturer crippled into OHCI 1.0 
mode for no known reason.
-- 
Stefan Richter
-=====-==--- =--= =---=
http://arcgraph.de/sr/



