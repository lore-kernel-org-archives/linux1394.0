Message-ID: <440AB90A.8000801@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: cpu usage of dma_region_sync_for_cpu
References: <20060301225011.GX1055@surrealistic.net> <44098135.6040105@joow.be>
In-Reply-To: <44098135.6040105@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 16:33:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Jim Westfall <jwestfall@surrealistic.net>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> When doing source code annotation most CPU use was concentrated on
> the modulo operator.
...
> cntr = (cntr++) % 8000;
> 
> especially within packet callbacks this is bad (at least on my AthlonXP 
> system)
> 
> I've replaced all these counters with code like this:
> 
> cntr++;
> if (cntr==8000)
>     cntr=0;
> 
> which should work for increment-by-one counters.
...

If the 2nd operand was a power of 2, % a could be replaced by & (a-1).
-- 
Stefan Richter
-=====-=-==- --== --=-=
http://arcgraph.de/sr/



