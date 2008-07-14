Message-ID: <487B919D.2010008@s5r6.in-berlin.de>
Date: Mon, 14 Jul 2008 19:49:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	<4879E537.5070807@s5r6.in-berlin.de>	<1215966984.17963.55.camel@pisces.mit.edu>	<487A50C9.8060907@s5r6.in-berlin.de>
	<1215984773.7646.3.camel@pisces.mit.edu> <487B20A4.10509@joow.be>
In-Reply-To: <487B20A4.10509@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> On a slightly different topic:
> 
> Is the OHCI hardware byte-swap feature used in the new modules?
> If not: why not?

Do you mean HCControl.noByteSwapData (OHCI 1.1 table 5-12)?

"Motherboard implementations" (whatever that is) are not required to 
implement it.  And if it is implemented, it can only be globally enabled 
or disabled during driver initialization.  It cannot for example be 
selectively set for a specific isochronous or asynchronous DMA context 
alone.
-- 
Stefan Richter
-=====-==--- -=== -===-
http://arcgraph.de/sr/



