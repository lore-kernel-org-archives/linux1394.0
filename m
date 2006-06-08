Message-ID: <4488941A.6000206@s5r6.in-berlin.de>
Date: Thu, 08 Jun 2006 23:18:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: performance optimisations (take 2)
References: <4467ACEB.1030603@joow.be> <447DDFE8.4090104@s5r6.in-berlin.de>
	<447E9BED.3070006@joow.be>
In-Reply-To: <447E9BED.3070006@joow.be>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>

Pieter Palmers wrote on 2006-06-01:
> The thing I'm mostly interested in is the "dummy read of the cycle 
> timer" in hbsp_iso_xmit_queue:
> 
>        /* wake DMA in case it is sleeping */
>        reg_write(xmit->ohci, xmit->ContextControlSet, 1 << 12);
> 
>        /* issue a dummy read of the cycle timer to force all PCI
>           writes to be posted immediately */
>        mb();
> 
>        reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);
> 
> It's definatly a performance killer. But why is it there?
...

Although I didn't get to the answer yet, I found the svn check-in which 
added these lines. Alas it was one big block of code, i.e. the diff 
doesn't tell you more than the comment already says.

r562 | dmaas | 2002-08-28 18:33:01 +0200 (Wed, 28 Aug 2002) | 1 line

ohci1394 implementation of new kernel ISO API

  branches/rawiso/ohci1394.c |  674 +++++++++++++++++++++++++++++++++++++
  1 files changed, 674 insertions(+)

But maybe Dan remembers the reason behind this method.
-- 
Stefan Richter
-=====-=-==- -==- -=---
http://arcgraph.de/sr/



