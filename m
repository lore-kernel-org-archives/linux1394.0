In-Reply-To: <dd5af1361036ad05e4ea27cb6e261a68@pocketinet.com>
References: <dd5af1361036ad05e4ea27cb6e261a68@pocketinet.com>
Mime-Version: 1.0 (Apple Message framework v730)
Message-Id: <BE9ADC40-046D-453E-BCDF-BF44A516144A@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: problems with VIA VT6306L chipsets
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 18:55:28 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@pocketinet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Looks like the Agere FW323 has 8 transmit and 8 receive iso contexts:

http://www.agere.com/entnet/1394.html

.niels

Niels Gabel -- FireWire CPU Software
Apple Computer, Inc.

On Jul 6, 2005, at 6:17 PM, Travis Griggs wrote:

> Some of this was hinted at with earlier posts which Dan Dennedy was  
> kind enough to reply to. We've been using IOGear cards, with what I  
> believe is a TI 1394 chipset. With Dan's latest xmit fixes, these  
> appear to be pretty stable for us. Much thanks.
>
> For a separate product, we've been in search of a card with more  
> iso recv contexts (we need 6, and many of the chipsets seem to do  
> the bare minimum of 4--it is the chipset that sets this limit,  
> right?). We've found one with the VIA VT6306L chipset (you have to  
> have the "L", without the "L" it only has 4, we're thinking: "Yeah,  
> the L stands for _L_ots").
>
> The problem is, when I plug this card in and run the same kind of  
> test that makes me feel good about the IOGear card, it doesn't go  
> so well. Recv hangs indefinitely pretty quick. I'm note sure the  
> best way to proceed. I can go back into driver hacking mode,  
> something I'm only a newbie at, but need to be better, but am also  
> under huge schedule pressure right now. If someone else knows of  
> another chipset that provides 8 recv contexts, I'd happily give  
> that a try. I'd be willing to send some of these cards (or send you  
> money so you can run down to Fry's and buy some) or a combination  
> of both, or... the point is, we're pretty desperate to see stable  
> send/recv with one of these 8 recv context cards. The test program  
> we use is attached (it's a slightly modified version of one I  
> posted a while back). To test with it, we fire up to machines, plug  
> 'em together with a 1394 cable, and execute something like:
>
> box1:root# ./lotsasend -1 -2 -3 -4
> box2:root# ./lotsasend 1 2 3 4
>
> --
> Travis Griggs
> Objologist
> "There are a thousand hacking at the branches of evil to one who is  
> striking at the root"-- Henry David Thoreau
>
>
> <lotsasend.c>
>




