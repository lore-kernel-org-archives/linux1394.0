Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <427BACAE.8010606@dennedy.org>
References: <c840e15f86e5ddd6f076fcc9611d7c09@key.net> <427BACAE.8010606@dennedy.org>
Message-Id: <e9cc1bc868ccecb338a5c32aff98e72b@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Cycle seconds
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 12:12:42 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On May 6, 2005, at 10:43, Dan Dennedy wrote:

> An iso packet contains a 16bit timestamp trailer. It contains the 13 
> bits of the cycle counter (8KHz) and therefore only has 3 bits for 
> representing seconds. This is already supplied in the callback. In 
> ohci1394.c, ohci_iso_recv_bufferfill_parse():
>
> 	/* parse timestamp */
> 	cycle = p[recv->dma_offset+0] | (p[recv->dma_offset+1]<<8);
> 	cycle &= 0x1FFF;
>
> In ohci_iso_xmit_task():
> 	/* parse cycle */
> 	cycle = le32_to_cpu(cmd->output_last.status) & 0x1FFF;
>
> Try removing the maskings from those operations. The goal of the 
> design here was to do the iso header/trailer parsing and provide 
> discrete values to the user, but I suppose Dan Maas did not want to 
> add another item to the callbacks' parameter lists.

I'm fine with 8 seconds of additional information. I'm actually using a 
chasing counters, odd or even, to get simply just 2 seconds of delay 
(rather than the nominal one). I'd just like a cleaner way to do it. 
Going to 4 might be handy, but that's definitely tops.

It sounds Iike this is a change to the userspace library code then? 
It's not something I can access as is from the current library?

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




