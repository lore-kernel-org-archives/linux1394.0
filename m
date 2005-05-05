Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <c840e15f86e5ddd6f076fcc9611d7c09@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Cycle seconds
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 22:18:32 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

One of the nice things about the isochronous firewire bus is the built 
in time stamping via the cycle count. I use it quite a bit to 
coordinate data recv'ed with data xmit'ed. Which works well as long as 
any of the differences in timing are less than a second. But if there 
more than a second, then it gets kinda hard. IIRC, there's a 3 bit 
cycle seconds somewhere in the packet. Is there anyway to get access to 
this in an isoch callback. I think I asked about this a long time ago, 
I've searched the archives as well as google, but am not turning 
anything up.

TIA

--
Travis Griggs
Objologist
10 2 letter words: "If it is to be, it is up to me"


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




