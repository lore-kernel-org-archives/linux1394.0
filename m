In-Reply-To: <1119562413.5160.9.camel@kino.dennedy.org>
References: <be46a56c46cdce0513c6ea85aea7e288@key.net> <5b299a799c14569f5f42ddce5f5a2df9@miriamtech.com> <1119562413.5160.9.camel@kino.dennedy.org>
Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <b68b419c15e7040a5637e2339e361154@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: xmit isoch hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 24 10:58:12 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
Cc: Ken Treis <ken@miriamtech.com>, Steve Wagner <swagner@key.net>, Ken McGarvey <kmcgarvey@key.net>

On Jun 23, 2005, at 14:33, Dan Dennedy wrote:

> On Thu, 2005-06-23 at 14:12 -0700, Ken Treis wrote:
>> On Jun 23, 2005, at 12:26 PM, Travis Griggs wrote:
>>
>>> Begin forwarded message:
>>>
>>>> From: Dan Dennedy <dan@dennedy.org>
>>>> Date: June 22, 2005 19:08:22 PDT
>>>> To: Travis Griggs <tgriggs@key.net>
>>>> Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
>>>> Subject: Re: xmit isoch hangs
>>>>
>>>> No because of the meaning of n_packets in each case. The xmit case
>>>> creates a problem when the xmit buffer underflows. In that case,
>>>> libraw
>>>> would send max #packets before DMA has a chance to send the first 
>>>> new
>>>> packet. Due to the way the DMA descriptor design maintains a "gap"
>>>> where
>>>> the current last descriptor indicates end-of-program, when sending 
>>>> max
>>>> #packets the gap ends up not incrementing because it goes full 
>>>> circle!
>>>> So the DMA is still at the same stop point and can not resume. IMO, 
>>>> it
>>>> is safer to just not send max #packets and avoid the situation all
>>>> together rather than to detect it and workaround it.
>>
>> Hi Dan,
>>
>> Given that we don't want to fill the ring buffer to the point of
>> wrap-around, should we also change the guard clause in (kernel) iso.c,
>
> you meant raw1394.c
>
>> line 2509:
>>
>>     if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle))
>>        return -EINVAL;
>>
>> to something like ">= hpsb_iso_n_ready"? The libraw patch will now
>> ensure that we don't hit that condition, but if that's really a
>> limitation of the driver then it seems the driver should enforce it.
>
> Yes, I was not happy with leaving the driver exposed to the problem.
> Originally, I was thinking of something lower level and more specific 
> to
> the problem, but this simple guard might be better.
>
>> Thanks again for the patch. In our tests, things are working OK so 
>> far.
>
> Good, are you working with Travis Griggs or did you run into this
> problem as well?
>

Dan,

Actually, I think Ken and I were more of the mind to put the guard in 
both places. Can't be safe enough with this stuff. :)

We're pretty sure we've seen a serious improvement in stability with 
this patch. I was really to say "commit it!" and call it quits. In 
fact.... checking... looks like you did commit that change as 157.

Then last night, I noticed that our long running test had a stall. I 
was so flustered. I hate trying to fix this kind of stuff :)

On further investigation though, I noticed that it was accompanied by a 
same time entry in kern.log, we'd hit that DEAD bit. I *think* I could 
conclude that it's still possible to get the card to have a fatal error 
(which leads to a xmit timeout), but that the source of the userland 
xmit timeouts is fixed. This has lead me to some other thoughts.

We are currently using an IOGear card with the TI chipset on it. One of 
the guys here had done some stress testing with firewire drives with a 
number of cards with this chip running under Windows. He found that it 
failed pretty readily under stress, whereas cards that used the VIA 
chipset did not. What would any of your thoughts be to the possibility 
that the DEAD state of the card is a chipset "feature" and that 
switching to a VIA card would fix things? My plan is to see if I can't 
get one more failure, and then switch cards and see if that improves 
things.

The other thought I had, had to do with the droppedPackets argument of 
the callback. As we were brainstorming here, I realized that I could 
not definitively say what the nature of that value was. I've always 
assumed it was a count of the number of packets missed. We log when 
this is non-zero in our app, and one thing I'd noticed is that it's 
always 1. Never 2 or something greater. So I went and investigated at 
the driver level how this is dealt with. If I've correctly deduced that 
it is the "iso->overflows" counter, then this is zeroed in two spots, 
and incremented for no less than 6 individual reasons, two of which 
seem to do with xmission. I'm very tempted to make this more of bit 
mask for different errors, at least for debugging purposes, and see 
just which one of those errors is causing my "drops" which may be 
something not entirely drops. Thoughts?

--
Travis Griggs
Objologist
10 2 letter words: "If it is to be, it is up to me"


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




