Message-ID: <416AF1FC.706@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
References: <26adb4b84a52056cd326bfcedc1d49d4@localhost>
In-Reply-To: <26adb4b84a52056cd326bfcedc1d49d4@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 11 13:53:29 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Mark Knecht wrote:
> 
>>    I don't want to be too pessimistic, but I have this problem also on 
>> some peripherals. It's been around for a long time. These peripherals 
>> have never worked correctly for me under Linux while they work fine 
>> under Windows.
> 
> ...
> 
>> we had to raise the size of a certain capacitor on the card from 220uF 
>> to 270uF and then everything worked fine. Both caps were in spec, 
>> according to the 1394 spec, but this card needed a bit more 
>> capacitance than other cards we had done.
> 
> 
> Is it possible that such a condition can be triggered by whatever
> change in behaviour of the PC, caused by whatever change from kernel
> 2.6.8 to 2.6.9-rc?

Humm, as the two snippets above say, these peripheral have never worked 
under Linux for me. Hasn't mattered what kernel I try. They just don't 
work. They do work under Windows.

The need to change the capacitor was specific to a certain adapter card, 
which I related as it was similar to an earlier story about changing 
(IIRC) fuses. The issue was that on this card we never saw the problem 
until we tested against a specific 1394 hard drive. Against all other 
peripherals we worked just fine.

I did run across one thing this morning that may play into Sean's 
issues. I don't know. I have a laptop with a newer TI OHCI controller 
going to two external hard drives. The drives are in series.

PC <--> drive_1 <--> drive_2

For whatever reason, and this seems both repeatable and partially 
because I don't know where to put 1394 drivers under FC2, if I modprobe 
ohci1394 from a terminal after the machine has booted then dmesg tells 
me that the first drive is attached, but tells me nothing about the 
second drive. However, when I modprobe sbp2 it then tells me both drives 
are attached. Why should this be?

And actually, what is the preferred way to place 1394 driver calls in 
modprobe.conf under FC2?

thanks,
Mark



