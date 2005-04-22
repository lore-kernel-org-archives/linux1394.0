From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: What exactly does "processing is probably too slow" mean?
Message-Id: <20050422200205.681dbf02.unrau@papillon.ru>
In-Reply-To: <57962.192.91.147.35.1114176854.squirrel@192.91.147.35>
References: <57962.192.91.147.35.1114176854.squirrel@192.91.147.35>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 22 07:02:40 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> I am using a 400Mhz PC104 board, to control 2 camera's that store 2MB
> pictures using ARM.  The camera's are setup to take pictures at the same
> time, but when I do that it fails with the following message : "ohci1394:
> fw-host0: Waking dma ctx=0 ... processing is probably too slow", It works
> fine with only 1 camera connected, is this a problem with not having
> enough horsepower?  I thought maybe it could be that I was doing too much
> processing in the arm_callback, but I commented it all out, and it still
> fails.  I am using the vanilla 2.6.11 ieee1394 stuff.

I had same problems.
It occurs because in function arm_get_buf() in raw1394.c 
interruptions are forbidden (spin_lock_irqsave()) for the period
of copying data to user space.

The most simple way of the decision of this problem - splitting
of one call raw1394_arm_get_buf() for all frame on some, for examle
by 64k.


-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



