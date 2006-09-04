Message-ID: <44FBE0F5.8030203@s5r6.in-berlin.de>
Date: Mon, 04 Sep 2006 10:16:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394 crash
References: <44EE48C7.6050604@pobox.com>
In-Reply-To: <44EE48C7.6050604@pobox.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian White <bcwhite@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

Brian White wrote on 2006-08-25:
> I have a Panasonic PV-DV53D camera that will cause a computer to crash
> if it is connected to a FireWire port on a computer.  The camera used to
> work just fine; I've transferred many hours of tape and even more hours
> of direct capture.  However, about a week ago the camera started acting
> strange.  If I plug it in to a Linux machine, that machine dies
> immediately.  If the camera is plugged in and turned on, the machine
> dies during boot when it loads the ohci1394 module.
> 
> Watching the console, I can see a constant stream of "SelfID is
> inconsistant" messages followed by a set of two numbers that are often
> all 0's but often appear to be random, too.

So the host adapter's self ID buffer gets flooded with garbage over and
over again.

> The system is efftively
> dead because of these constant interrupts.  Disconnecting the camera
> does not change anything.  Only a hard-reset will work.

After you disconnected the camera, does the kernel continue to log these
messages, or does it freeze? Could you check this from a text console?
(I.e. switched away from X11, with klogd logging to the console instead
of syslog.)

I think it is tolerable that the machine is more or less blocked while a
defective device is attached. There is not much that can be done against
a flood of hardware interrupts. It would be nice though if the machine
would get back to normal once the device was unplugged.

> This occurs with two IBM ThinkPad's using the same IEEE1394 pcmcia card
> and my desktop unit with an internal IEEE1394 card.  Each of the
> machines has a different kernel version, being 2.4.27, 2.6.17, and
> 2.6.8, respectively.  All three of these machines worked with the camera
> previously and all three stopped working with the same behavior at the
> same time.
> 
> I've now bought a new Panasonic camera, a PV-DV52D, and it is working
> just fine, as did a Sony camera I borrowed from a friend.  There is 
> definitely a problem with my old camera.
> 
> The fact that the camera has a problem, however, doesn't change the fact
> that the machine is dying rather than handling the problem gracefully.
> 
> If you wish, I will mail the camera to someone so you can test/debug
> this yourself.  Unfortunately, I do not have a spare battery or AC
> adapter to send with it, but it does appear to be a standard round jack,
> center negative, DC supply.  I'll have to look up the actual voltage for
> you.
> 
> Any takers?
> 
>                                            Brian
>                                  ( bcwhite@precidia.com )
> 
> -------------------------------------------------------------------------------
>      In theory, theory and practice are the same.  In practice, they're not.

-- 
Stefan Richter
-=====-=-==- =--= --=--
http://arcgraph.de/sr/



