Message-ID: <476582F9.30406@joow.be>
Date: Sun, 16 Dec 2007 20:56:41 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: ohci_schedule_iso_tasklets weirdness
References: <476576FB.70108@joow.be> <47657C55.9090601@s5r6.in-berlin.de>
In-Reply-To: <47657C55.9090601@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> In ohci1394.c, shouldn't the following:
>>
>> -----------------------------------------------------------
>> static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
>>                       quadlet_t rx_event,
>>                       quadlet_t tx_event)
>> {
> ...
>>        if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
>>            tasklet_schedule(&t->tasklet);
>>        else if (rx_event & mask)
>>            tasklet_schedule(&t->tasklet);
> ...
>> be:
> ...
>>        if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
>>            tasklet_schedule(&t->tasklet);
>>        else if (t->type == OHCI_ISO_RECEIVE && rx_event & mask)
>>            tasklet_schedule(&t->tasklet);
> 
>>From the looks of it, I think you are right.  Strange though, this code
> has been this way for years.

I think it just results in extra overhead. The tasklet is scheduled 
while it doesn't have to be. But it simply doesn't do anything.

Greets,

Pieter



