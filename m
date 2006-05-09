Message-ID: <44610FF7.1030306@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <445FBCCF.5060101@gmx.net>
In-Reply-To: <445FBCCF.5060101@gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  9 14:58:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Maurer <Jens.Maurer@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Jens Maurer wrote:
> Pieter Palmers wrote:
>>      /* Make sure we handle everything, just in case we accidentally
>>       * enabled an interrupt that we didn't write a handler for.  */
>> -    if (event)
>> +    if (event_left)
>>          PRINT(KERN_ERR, "Unhandled interrupt(s) 0x%08x",
>> -              event);
>> +              event_left);
>>  
>>      return IRQ_HANDLED;
>>  }
> 
> 
> Why not just check for ~(bitmask of all handled stuff), as
> shown above?

That "Unhandled interrupt" coda is there to warn when ohci_initialize() 
was forgotten to be adapted to changes in ohci_irq_handler(). If you 
check against bitmask_of_all_handled_stuff, you add a 3rd point which 
has to be kept in synchron, which goes against the purpose of that check 
in the first place.

If the cascade of "event_left &= ~interrupt_event_code" is such a 
problem for you, then I suggest you replace it either by

	if (event & (all_other_event_codes_known_to_mankind))
		PRINT(KERN_ERR, "Unhandled interrupt(s) 0x%08x", event);

or by a mere comment near the top of ohci_irq_handler() like:

/*
  * If event are added or removed here, remember to adjust
  * ohci_initialize().
  */

-- 
Stefan Richter
-=====-=-==- -=-= -=--=
http://arcgraph.de/sr/



