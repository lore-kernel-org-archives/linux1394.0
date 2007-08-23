Date: Thu, 23 Aug 2007 11:23:17 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708231823.l7NINH5O022468@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: mhaenel@baumergroup.com

>that sounds to me like our very old SMP lockup problem for asynchronous
>transfer. Some time ago I found a good solution for my need as described here:
>http://marc.info/?l=linux1394-devel&m=112323572730905&w=3
>and here:
>http://marc.info/?l=linux1394-devel&m=111686572002047&w=3

>Unfortunately, both patch weren't accpted to the kernel tree sources.
>Basically the one disabled some spinlocks inside raw1394 and the other
>one just restricts the async receive queue. I assume the second one will
>solve your problem.

>Maybe you just try it and give us a response if it worked for you.

Thank you!

The patch doesn't apply to my new kernel but I thought I would 
just try this (rather than think about it ;-)

#undef spin_lock_irqsave
#undef spin_unlock_irqrestore
#define spin_lock_irqsave(x,y) do {} while(0)
#define spin_unlock_irqrestore(x,y) do {} while(0)

Compiling now...
What do you think my chances are?




