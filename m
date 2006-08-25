Message-ID: <44EE48C7.6050604@pobox.com>
Date: Thu, 24 Aug 2006 20:48:07 -0400
From: Brian White <bcwhite@pobox.com>
MIME-Version: 1.0
Subject: ohci1394 crash
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have a Panasonic PV-DV53D camera that will cause a computer to crash
if it is connected to a FireWire port on a computer.  The camera used to
work just fine; I've transferred many hours of tape and even more hours
of direct capture.  However, about a week ago the camera started acting
strange.  If I plug it in to a Linux machine, that machine dies
immediately.  If the camera is plugged in and turned on, the machine
dies during boot when it loads the ohci1394 module.

Watching the console, I can see a constant stream of "SelfID is
inconsistant" messages followed by a set of two numbers that are often
all 0's but often appear to be random, too.  The system is efftively
dead because of these constant interrupts.  Disconnecting the camera
does not change anything.  Only a hard-reset will work.

This occurs with two IBM ThinkPad's using the same IEEE1394 pcmcia card
and my desktop unit with an internal IEEE1394 card.  Each of the
machines has a different kernel version, being 2.4.27, 2.6.17, and
2.6.8, respectively.  All three of these machines worked with the camera
previously and all three stopped working with the same behavior at the
same time.

I've now bought a new Panasonic camera, a PV-DV52D, and it is working
just fine, as did a Sony camera I borrowed from a friend.  There is 
definitely a problem with my old camera.

The fact that the camera has a problem, however, doesn't change the fact
that the machine is dying rather than handling the problem gracefully.

If you wish, I will mail the camera to someone so you can test/debug
this yourself.  Unfortunately, I do not have a spare battery or AC
adapter to send with it, but it does appear to be a standard round jack,
center negative, DC supply.  I'll have to look up the actual voltage for
you.

Any takers?

                                           Brian
                                 ( bcwhite@precidia.com )

-------------------------------------------------------------------------------
     In theory, theory and practice are the same.  In practice, they're not.




