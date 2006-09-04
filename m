Message-ID: <44FC7B81.5050308@pobox.com>
Date: Mon, 04 Sep 2006 15:16:17 -0400
From: Brian White <bcwhite@pobox.com>
MIME-Version: 1.0
Subject: Re: ohci1394 crash
References: <44EE48C7.6050604@pobox.com> <44FBE0F5.8030203@s5r6.in-berlin.de>
In-Reply-To: <44FBE0F5.8030203@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

>>I have a Panasonic PV-DV53D camera that will cause a computer to crash
>>if it is connected to a FireWire port on a computer.  The camera used to
>>work just fine; I've transferred many hours of tape and even more hours
>>of direct capture.  However, about a week ago the camera started acting
>>strange.  If I plug it in to a Linux machine, that machine dies
>>immediately.  If the camera is plugged in and turned on, the machine
>>dies during boot when it loads the ohci1394 module.
>>
>>Watching the console, I can see a constant stream of "SelfID is
>>inconsistant" messages followed by a set of two numbers that are often
>>all 0's but often appear to be random, too.
> 
> So the host adapter's self ID buffer gets flooded with garbage over and
> over again.
> 
> 
>>The system is efftively
>>dead because of these constant interrupts.  Disconnecting the camera
>>does not change anything.  Only a hard-reset will work.
> 
> After you disconnected the camera, does the kernel continue to log these
> messages, or does it freeze? Could you check this from a text console?
> (I.e. switched away from X11, with klogd logging to the console instead
> of syslog.)

These messages appear on the cosole.  If I'm watching my syslog console, 
I see no other messages but these.  Once it starts, I cannot do 
anything.  It continues even after I disconnect the camera.


> I think it is tolerable that the machine is more or less blocked while a
> defective device is attached. There is not much that can be done against
> a flood of hardware interrupts. It would be nice though if the machine
> would get back to normal once the device was unplugged.

It's not more-or-less, though.  It's effectively dead.  Absolutely 
nothing works except a hard reset.  You're right that you can't do much 
against problematic hardware (except disable the interrupt, I guess) but 
since it happened on three different machines with two different 
firewire cards... is it hardware?


>>This occurs with two IBM ThinkPad's using the same IEEE1394 pcmcia card
>>and my desktop unit with an internal IEEE1394 card.  Each of the
>>machines has a different kernel version, being 2.4.27, 2.6.17, and
>>2.6.8, respectively.  All three of these machines worked with the camera
>>previously and all three stopped working with the same behavior at the
>>same time.
>>
>>I've now bought a new Panasonic camera, a PV-DV52D, and it is working
>>just fine, as did a Sony camera I borrowed from a friend.  There is 
>>definitely a problem with my old camera.
>>
>>The fact that the camera has a problem, however, doesn't change the fact
>>that the machine is dying rather than handling the problem gracefully.
>>
>>If you wish, I will mail the camera to someone so you can test/debug
>>this yourself.  Unfortunately, I do not have a spare battery or AC
>>adapter to send with it, but it does appear to be a standard round jack,
>>center negative, DC supply.  I'll have to look up the actual voltage for
>>you.
>>
>>Any takers?

                                           Brian
                                   ( bcwhite@pobox.com )

-------------------------------------------------------------------------------
     In theory, theory and practice are the same.  In practice, they're not.



