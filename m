Date: Sun, 1 May 2011 23:43:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Bug in recent ohci_set_config_rom implementations
Message-ID: <20110501234328.6699f111@stein>
In-Reply-To: <33E4FC45-29B2-448D-ACCB-34EA27EDB36E@mhlabs.com>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein>
	<33E4FC45-29B2-448D-ACCB-34EA27EDB36E@mhlabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 01 B.J. Buchalter wrote:
> On Apr 30, 2011, at 7:24 AM, Stefan Richter wrote:
> > bus_reset_tasklet is the only point (besides pci_remove)
> > at which a buffer that was announced by reg_write(ohci,
> > OHCI1394_ConfigROMmap, ...) can be deallocated.
> 
> I was afraid of that -- just was not sure about the HW requirements. I need more time to
> digest what you have written about the 2 buffer solution. I am a bit concerned that you 
> might need 3 buffers. 

If a 2 buffers solution does not work for some reason, we might
perhaps need an unbound number of buffers.

> I have thought about what you wrote, and I think that the following may work:
[...]
>     -> under the lock, we can still update the data in the pending cr dma buffer, and the
>        ohci->next_header
[...]
> I think this fixes the issues with releasing the DMA buffer and I am 99% that this will
> either update the pending buffer before the HW registers are updated, or will post a new
> pending buffer if the HW registers have already been updated.
> 
> This works on my box, but I have not tested against a bus reset coming in between the
> first posting and the expected bus reset occurring.
> 
> Please let me know what you think...

This should look to the OHCI like what my patch from today looks to it.

One thought occurred to me right now.  Consider this sequence:

  - we are in bus generation "n",
    no Config ROM change since last bus reset

  - bus reset happens, OHCI continues to use old Config ROM image "A",
    we are in bus generation "o"

  - ohci_set_config_rom is executed, image "B" created

  - per ohci_set_config_rom's write to ConfigROMmap,
    the OHCI takes note to use image "B" in generation "p"
    but will continue to perform DMA from image "A" during generation "o"

  - bus_reset_tasklet is executed, configures BusOptions and ConfigROMmap
    based on the new image "B",
    designates buffer of image "A" as free for staging of upcoming ROM
    updates

With my patch, the OHCI will be showing a wild mixture of ROM data from
version "A", "B", and possibly "C" during generation "o".

With your current patch, the same problem occurs, but in addition the
buffer that held image "A" and is still used for DMA during generation "o"
is deallocated by bus_reset_tasklet.

Maybe this can be solved by some kind of generation tracking.

Or maybe this can be solved by reading ConfigROMmap in bus_reset_tasklet.
If OHCIs implement read accesses to ConfigROMmap correctly as described in
the spec (notably, do not accidentally show contents of the
ConfigROMmapNext shadow register), then bus_reset_tasklet can read
ConfigROMmap to safely figure out which buffer to bless as the current one
and which as the next one for the rest of the bus generation which
bus_reset_tasklet is starting.
-- 
Stefan Richter
-=====-==-== -=-= ----=
http://arcgraph.de/sr/



