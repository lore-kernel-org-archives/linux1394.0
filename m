Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <a09b6309544d03eff8e7414c56a8e037@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Should xmit loop_iterate *ever* block?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 11 11:34:17 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Or block for a long period that is. We have found that from time to a 
loop_iterate() call on an isoch xmit channel will just block 
indefinitely. We've put a poll() in front of it to detect when that 
might happen and put all kinds of bandaids on it. But what I really 
want to know is why this would _ever_ happen. It seems like you should 
always be able to write data, even if no one's listening. Thoughts?

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




