Message-ID: <416A9B88.4070307@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
References: <BAY9-F18uAy0BYTxHwM00006026@hotmail.com>
In-Reply-To: <BAY9-F18uAy0BYTxHwM00006026@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 11 07:44:37 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: sean darcy <seandarcy@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

sean darcy wrote:
> 
> 
> So what would cause in_bus_reset to stay on?
> 
> sean
> 
> 
> 

Sean,
    I don't want to be too pessimistic, but I have this problem also on 
some peripherals. It's been around for a long time. These peripherals 
have never worked correctly for me under Linux while they work fine 
under Windows. I have about 5 machines here at work with 1394 in them. I 
have about 1215 peripherals here at any given time. They are all 
dual/triple boot. I've used Creative Labs 1394 adapters, Via 1394 
adapters, TI 1394 Adapters, Sony 1394 adapters and ControlNet 1394 
adapters, all with essentially the same results.

    For whatever reason I've seen this problem far more, in my 
experience, with removable media drives, both DVD and CDRW. I don't see 
it very often with hard drives. I have a couple of cameras but frankly 
do not make all that much use of them in my work. That said I do not 
remember seeing this problem with cameras.

    I've tried debugging this a bit with nosy but it's hard to figure 
out what's going on.

    All that said, ControlNet was recently going through certification 
on an OHCI controller card at one of the labs that does this sort of 
work. Early on in the certification process the card was doing fine, but 
then we ran into a specific hard drive that we just didn't work with. 
The system booted but couldn't see the drive. Long story short, it 
turned out that (for whatever reason...) we had to raise the size of a 
certain capacitor on the card from 220uF to 270uF and then everything 
worked fine. Both caps were in spec, according to the 1394 spec, but 
this card needed a bit more capacitance than other cards we had done. Go 
figure...

    I'd love to see and participate in a concerted effort on the part of 
users and developers to weed this problem out. I think, however, that 
this will be highly difficult since Ben has just called for someone else 
to help out as I guess he has duties elsewhere.

With best regards,
Mark

P.S. - I have not tested them all under 2.6.9 yet, but early results 
look unchanged from earlier days.



