Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <6bf01c134a38554c4181c992dd6d32e4@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: punctured assumption
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 09:01:45 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I discovered something about libraw recently that kind of surprised me. 
It rendered one of my assumptions wrong. I'm not completely sure I 
understand still.

I have some code that runs on a PC and does processing in the libraw 
isochronous receive callback. I know that you have to get in and out of 
this callback relatively quick. But I was slowly accumulating more and 
more work there. I knew that if I get doing too much work, I would 
start seeing dropped packets. I thought that would be all.

But it wasn't. I discovered that the need to get in and out of that 
callback is actually much more tight than just having enough processing 
power. I also discovered that when it does backup, if that box is the 
root node, it not only backs up processing locally, but causes other 
boxes nodes on the bus to quit doing there thing. I know this because 
we have some embedded devices on the bus, which on each cycle, evaluate 
whether they ought to send data or not. The devices buffer this data 
up, expecting that these buffers will be flushed on a regular basis. If 
too much data is there, then an error is flagged. The thing is, we were 
well under the bandwidth limit, but they started backing up! I found 
that this was related to doing too much work in the callback over on 
the other box! Which violated my assumption that the nodes on a 
firewire bus are somewhat autonomous of each other.

It was time to move the callback data acquisition and data processing 
into separate threads anyway, so that's been done and is the better 
thing to do. Still, I don't understand why the effects of "backing up" 
didn't stop at dropped packets.


--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




