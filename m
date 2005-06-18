Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <ebc7e9eff9e1810a8a79018b6f3e1cb1@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: recv_int cannot allocate memory
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 18 12:41:31 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I just noticed something weird. With the latest repository stuff 
compiled into 2.6.11.12, if you give a packet size that is too small 
(like say, 32), it gives the cannot allocate memory error. This seems 
weird. Running up to (256 + 8) (8 for the packet per buffer), and it 
works fine. No change in either the packet count (400) or requested irq 
(1).

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




