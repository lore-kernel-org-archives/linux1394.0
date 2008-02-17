Message-ID: <47B8B4D3.7020901@s5r6.in-berlin.de>
Date: Sun, 17 Feb 2008 23:27:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso transmit reliability
References: <47B8AC27.7000600@joow.be>
In-Reply-To: <47B8AC27.7000600@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Can anyone tell me to what extent ISO transmission is tested/used in the 
> old stack?

It's a sure bet that only /very/ few people use this feature of the
stack, compared to iso reception and to async I/O.

> I'm seeing a lot of weirdness once packet sizes get larger than 1k. I'm 
> trying to figure out why this is, but I can't grasp it yet. I'm starting 
> to wonder whether the memory barrier approach used still holds when pci 
> bridges start to play a role...

Interesting thought.  I will stow your mail away to hopefully examine
the code WRT this later this month.

You wrote earlier that an O2Micro controller and a TI controller (the
latter a PCIe one) but not a NEC controller were affected.  Is the NEC
controller in a PC without PCI bridge?  Did transmission work for you
better on older machines, or do you use it more extensively or with
other parameters nowadays?
-- 
Stefan Richter
-=====-==--- --=- =---=
http://arcgraph.de/sr/



