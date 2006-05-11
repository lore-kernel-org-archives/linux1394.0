Message-ID: <44630983.1070906@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de> <4461B23E.90208@joow.be> <4461D122.3070001@s5r6.in-berlin.de> <44621282.3020202@joow.be> <44622C2F.8010908@s5r6.in-berlin.de>
In-Reply-To: <44622C2F.8010908@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 11 02:54:01 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:

> Pieter Palmers wrote:
>
>> Stefan Richter wrote:
>>
>>>  - flags of special importance like error condition flags or the bus
>>>    reset flag may generally occur together with transmit or receive
>>>    event flags,
>>
>>
>> The thing is that I don't recall seeing any "cross-flag" influence in 
>> the interrupt handler, i.e. it looks as if it is independant of the 
>> processing order.
>
>
> You may very well be right. I will look closer into it.

(note: line numbers are for 2.6.16.15 code)

While we're at it, you might want to think about this:

the breakdown of cpu usage is something like this:
30% irq_handler
30% iso tasklet
30% hpsb_iso_xmit_queue_packet (iso.c)

I can't seem to find the reason why this queue function is that CPU 
hungry. Running oprofile source annotation indicates that the problem is 
somewhere in the vicinity of the spin_unlock_irqrestore at the bottom of 
the function, but it might very well be some lines higher. If you keep 
the % 8000 operation, oprofile indicates that as the problematic line, 
but if you introduce the increment_and_wrap, it indicates the 
spin_unlock_irqrestore.

The only reason I can come up with is the overhead of the isoctl 
function call: (iso.c:359)
    rv = iso->host->driver->isoctl(iso, XMIT_QUEUE, (unsigned long)info);

which is implemented as: (ohci1394.c:2177)

    static int ohci_isoctl(struct hpsb_iso *iso, enum isoctl_cmd cmd, 
unsigned long arg)
    {
        switch(cmd) {
            case XMIT_INIT:
                return ohci_iso_xmit_init(iso);
             [...]
            case XMIT_QUEUE:
                return ohci_iso_xmit_queue(iso, (struct 
hpsb_iso_packet_info*) arg);
             [...]

I'm wondering what the performance of such a switch branch is.  I see 
two potential icache misses here: one for fetching ohci_isoctl, and one 
for ohci_iso_xmit_queue.

I might raise the following question:
what if we introduce .isoctl_xmit_queue and .isoctl_recv_release fields 
into the hpsb_host_driver struct to bypass the switch overhead for these 
frequent calls?

And another one to think about:
what about reordering the struct members according to use frequency? 
Apparently this is good wrt cache performance (wasn't Andrew Morton 
working on something like this).

enough for now,
greets,

Pieter




