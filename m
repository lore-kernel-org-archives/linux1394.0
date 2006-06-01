Message-ID: <447E9BED.3070006@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: performance optimisations (take 2)
References: <4467ACEB.1030603@joow.be> <447DDFE8.4090104@s5r6.in-berlin.de>
In-Reply-To: <447DDFE8.4090104@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  1 00:49:12 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Pieter Palmers wrote on 2006-05-15:
>> Another patch with performance related optimisations for you all to 
>> check. When running 2 ISO streams (1TX, 1RX) in packet_per_buffer 
>> mode, cpu usage drops from 6.5% to 4% with this patch.
> 
> If you are confident that this can be pushed to broader testing, it'd be 
> nice if you brushed it up according to Documentation/CodingStyle and 
> especially split it into a series of smaller, logically more or less 
> independent patches. When you are doing so, perhaps add lkml to the 
> recipients for more eyes to look at the code.

I'll do that in the (near?) future.

The thing I'm mostly interested in is the "dummy read of the cycle 
timer" in hbsp_iso_xmit_queue:

        /* wake DMA in case it is sleeping */
        reg_write(xmit->ohci, xmit->ContextControlSet, 1 << 12);

        /* issue a dummy read of the cycle timer to force all PCI
           writes to be posted immediately */
        mb();

        reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);

It's definatly a performance killer. But why is it there? I'm reluctant 
to remove things without knowing what they intend to do. Not to mention 
proposing patches to LKML without knowing what I'm doing ;).

Don't get me wrong though, this is the only bit of the patch I'm not 
confident about.

Can you shed any light on this?

Pieter



