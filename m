Message-ID: <3E65F366.50301@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: WG: bug in raw1394.c?
References: <BKENJPGNIININCFIMMCFCEBGCAAA.Alexander.Landgraf@Thesycon.de>
In-Reply-To: <BKENJPGNIININCFIMMCFCEBGCAAA.Alexander.Landgraf@Thesycon.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 04:55:11 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Alexander Landgraf wrote:
> I write 20k at the address of 0xFFF0 0000 0000 in 10 packets (each 2k) and
> get only an
> ACK_COMPLETE from the other node. The bus analyzer shows only 10 packets
> which
> are all answered with an ACK_COMPLETE. I tested this between two linux nodes
> and
> between a linux and a windows node. The same behaviour occurs on the
> bus in both cases.

Indeed, when writing to that area, I get ACK_COMPLETE. It seems, that 
this is caused by the physical dma mechanism of ohci.
Maybe someone more familar with ohci could explain the purpose of that 
feature and why we enable this in the ohci driver. I would be 
interested, where the data goes, that is written to that area. Is it 
written somewhere into the hosts memory and corrupting the memory?
Why can I write to this address, but not read from it?

> was an error, because rcode was 0xF. But I can ignore the rcode because the
> acknowledge is ACK_COMPLETE? I'm right?

Yes, you can.
Maybe it would be cleaner to return some invalid code (e.g. 0xff), if we 
did not get a response, but in the current implementation the rcode is 
only valid in case of ACK_PENDING.

Manfred




