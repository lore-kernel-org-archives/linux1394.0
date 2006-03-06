Message-ID: <440C0F61.9010101@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: cpu usage of dma_region_sync_for_cpu
References: <20060301225011.GX1055@surrealistic.net> <44098135.6040105@joow.be> <440AB90A.8000801@s5r6.in-berlin.de>
In-Reply-To: <440AB90A.8000801@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  6 02:31:04 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Jim Westfall <jwestfall@surrealistic.net>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
> 
>> When doing source code annotation most CPU use was concentrated on
>> the modulo operator.
> 
> ...
> 
>> cntr = (cntr++) % 8000;
>>
>> especially within packet callbacks this is bad (at least on my 
>> AthlonXP system)
>>
>> I've replaced all these counters with code like this:
>>
>> cntr++;
>> if (cntr==8000)
>>     cntr=0;
>>
>> which should work for increment-by-one counters.
> 
> ...
> 
> If the 2nd operand was a power of 2, % a could be replaced by & (a-1).

I also considered this, but alas, I couldn't find any power-of-two. WRT 
to this it would have been a lot better if the ISO clock ran at 8192Hz 
instead of 8000Hz ;).

I think the code has either %8000 or %somevar, no power-of-two 
constants. I still have to check the %somevar code to check if this var 
is a power of two.

Pieter



