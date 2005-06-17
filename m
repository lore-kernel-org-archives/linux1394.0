Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <4d70a7fde4d17e29f34013c728ad6637@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: more on isoch xmit hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 17 14:28:59 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

With just one thread writing on one channel, we've noticed that the 
failures are few and far between. With two threads each transmitting on 
a different handle/channel, the failures come far more readily. Like 
every 20 seconds or so.

OTOH, I've written a small test program, that attempts to mimic only 
the xmission mode of our larger program. And I've been running it with 
_four_ xmission threads for an hour or so with nary a hitch. So I'm 
beginning now to suspect:

* Kernel preemption flag?
* The fact that not only is there xmission going on, but lots of 
reception as well
* That the reception occurs at different (lower) SCHED_RR priority than 
the xmitters

I'm sorry to be sharing the blow by blow soap opera of our firewire 
application woes with the list... I keep hoping that any moment, I'll 
reveal something about our system that will kick someone's memory and 
they'll say "ahahh! you can't do that! or you need to do so & so".


--
Travis Griggs
Objologist
"Conference calls: the appearance of doing work without the substance 
thereof" -- Bruce Boyer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




