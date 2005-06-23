In-Reply-To: <be46a56c46cdce0513c6ea85aea7e288@key.net>
References: <be46a56c46cdce0513c6ea85aea7e288@key.net>
Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <5b299a799c14569f5f42ddce5f5a2df9@miriamtech.com>
From: Ken Treis <ken@miriamtech.com>
Subject: Re: xmit isoch hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 23 14:15:13 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Travis Griggs <tgriggs@key.net>, linux1394-devel@lists.sourceforge.net

On Jun 23, 2005, at 12:26 PM, Travis Griggs wrote:

> Begin forwarded message:
>
>> From: Dan Dennedy <dan@dennedy.org>
>> Date: June 22, 2005 19:08:22 PDT
>> To: Travis Griggs <tgriggs@key.net>
>> Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
>> Subject: Re: xmit isoch hangs
>>
>> No because of the meaning of n_packets in each case. The xmit case
>> creates a problem when the xmit buffer underflows. In that case, 
>> libraw
>> would send max #packets before DMA has a chance to send the first new
>> packet. Due to the way the DMA descriptor design maintains a "gap" 
>> where
>> the current last descriptor indicates end-of-program, when sending max
>> #packets the gap ends up not incrementing because it goes full circle!
>> So the DMA is still at the same stop point and can not resume. IMO, it
>> is safer to just not send max #packets and avoid the situation all
>> together rather than to detect it and workaround it.

Hi Dan,

Given that we don't want to fill the ring buffer to the point of 
wrap-around, should we also change the guard clause in (kernel) iso.c, 
line 2509:

    if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle))
       return -EINVAL;

to something like ">= hpsb_iso_n_ready"? The libraw patch will now 
ensure that we don't hit that condition, but if that's really a 
limitation of the driver then it seems the driver should enforce it.

Thanks again for the patch. In our tests, things are working OK so far.

--
Ken Treis
Miriam Technologies, Inc.




