Subject: Re: [PATCH v3] firewire: ohci: AR rewrite
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CEF686B.4020604@ladisch.de>
References: <4CE4E5AD.6060100@ladisch.de>
	<1290396143.24787.1.camel@maxim-laptop> <4CEA73BF.6060400@ladisch.de>
	<1290485181.6743.12.camel@MAIN> <4CEB96D1.6010102@ladisch.de>
	<4CECBDCA.4000208@ladisch.de> <1290676656.4130.14.camel@maxim-laptop>
	<4CEE3897.9060508@ladisch.de>  <20101125152645.2cf9a0be@stein>
	<1290725186.31337.1.camel@maxim-laptop> <4CEF686B.4020604@ladisch.de>
Date: Fri, 26 Nov 2010 17:11:07 +0200
Message-ID: <1290784267.13342.4.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Fri, 2010-11-26 at 08:57 +0100, Clemens Ladisch wrote:
> Move the AR DMA descriptors out of the buffer pages, and map the buffer
> pages linearly into the kernel's address space.  This allows the driver
> to ignore any page boundaries in the DMA data and thus to avoid any
> copying around of packet payloads.
> 
> This fixes the bug where S800 packets that are so big (> 4080 bytes)
> that they can be split over three pages were not handled correctly.
> 
> Due to the changed algorithm, we can now use arbitrarily many buffer
> pages, which improves performance because the controller can more easily
> unload its DMA FIFO.
> 
> Furthermore, using streaming DMA mappings should improve perfomance on
> architectures where coherent DMA mappings are not cacheable.  Even on
> other architectures, the caching behaviour should be improved slightly
> because the CPU no longer writes to the buffer pages.
> 
> v2: Detect the last filled buffer page by searching the descriptor's
>     residual count value fields in order (like in the old code), instead
>     of going backwards through the transfer status fields; it looks as
>     if some controllers do not set the latter correctly.
> 
> v3: Fix an old resume bug that would now make the handler run into
>     a BUG_ON, and replace that check with more useful error handling.
>     Increase the buffer size for better performance with non-TI chips.
Works almost perfectly.
I can still see RCODE_BUSY errors sometimes, not very often though.
64K here eliminates these errors completely.
This is most likely due to nouveau drivers and lowest perf level I use
to lower card temperature.
That increases latencies too much I think.

Besides that the IO is just perfect.

Best regards,
	Maxim Levitsky




