Message-ID: <3E304F52.4060307@t-online.de>
From: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
MIME-Version: 1.0
Subject: Re: Question
References: <Pine.LNX.4.50.0301231220280.20016-100000@nemesis.cs.yorku.ca> <3E3032BB.1080101@t-online.de> <Pine.LNX.4.50.0301231340120.20016-100000@nemesis.cs.yorku.ca>
In-Reply-To: <Pine.LNX.4.50.0301231340120.20016-100000@nemesis.cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 23 12:25:10 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Andrew Hogue wrote:
> Hi,
> 
> 
>> I doubt it that such a card exists, because the IEEE1394 bandwith
>> is lower than 33MHz/32bit PCI.
>> 
>> Solution to your problem: Use multiple cards, and use a board with 
>> multiple independent PCI busses. Server-class chipsets have that, 
>> like those from Serverworks.
> 
> 
> Using multiple cards doesn't help much.  It will only allow me to 
> "connect" more cameras on one pc... this is what I currently do.  The
>  problem is the PCI bus bandwidth.  If you are streaming data from
> too many cameras then you hit the hard limit of the PCI bus and funny
> problems occur in the images.  I've found that 4 cameras on 2 cards
> works properly, but 8 on 4 cards obviously doesn't.
> 

That's why I wrote 'multiple independent PCI busses'. Each bus gives you
133MB/s max. Place 2 cards on every bus, and you should have enough
bandwidth.
On a board with 2 PCI busses, half of the slots will be connected to bus
#1, the other half to bus #2, each with 133MB/s of bandwith. Bigger
servers have lots of busses, often with only 1 slot, while typical PCs
have 5 slots on one bus, plus AGP, which is also an independent PCI bus
of sorts.
If you have a board with 64bit/66MHz PCI, you might already have
multiple PCI busses. Check with 'lcpci'. The first number is the bus number.

> Thus, the real solution is to use a higher bandwidth PCI bus, i.e. 
> 64bit@66MHz or 32bit@66MHz instead of the current 33bit@33MHz cards.
> This will allow more data on the bus and thus increase the number of
> cameras you can connect to.  I guess one could use a computer with a
> PCI-X bus, but I don't think a Firewire card exists yet for this.  If
> it does, I would certainly like to know who sells them.
> 

I may be wrong, but I think that the usual firewire interface cards have
multiple connectors, but only one channel, so your total bandwith for
all connected devices will be 400MBit/s. You'll be limited by the bus
speed before you run into the PCI bus bandwidth limit. That's what I
tried to say in my previous post.

> 
>> Another solution that I could think off:
>> 
>> Use a 1394b card (these should come with 64bit/66MHz PCI, since
>> they can actually use it) and a 1394b hub.
> 
> 
> Do they actually exist?  Who sells them?  Is there Linux support for
> them in the newer kernels?
> 

Haven't seen any, yet.

Jo




