Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <35c8dbf3367149c7ea3c1b054d1741ed@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: weird receive phenomonen
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 19 12:26:32 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

We have a (soft) real time data acquisition program that receives on 
multiple channels. We're not sure exactly how we get into this state, 
it seems to occur at startup time mostly, where the receive iterates() 
process long bursts of packets. We use an irq of 1 and ring size of 
400. The weird thing, is that after it "gets going" it tends to level 
off, and the separate receive threads interleave nicely. But when it's 
doing these long bursts, the other receive threads stall for too long 
to meet our soft real time requirements. We're not sure to suspect an 
increase in number of channels, a rise in bandwidth, or a switch to a 
Belkin card as a suspect. I assume that a sched_yield() inside of a 
callback is not a good thing? I admit to not even trying it.

--
Travis Griggs
Objologist
10 2 letter words: "If it is to be, it is up to me"


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




