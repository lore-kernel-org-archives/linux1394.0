Message-ID: <3FE213FB.40906@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: how to receive a fixed amount of isochronous data?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 18 12:55:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I think I've seen this discussed tangentially in the list... I want to 
recieve a fixed number of data packets (isochronous). Turns out 2048 of 
'em, of size 2048. I've got the ring buffer set up at a 1000 and the 
latency at 100. It seems to pick up a little data from the last fixed 
chunk transmission, like it never got finished sucking that stuff off. 
Should I be telling my hardware guys to put a sync bit on the first 
packet? But then how do I make sure I drain it all the way?

TIA

-- 
Travis Griggs
Objoligist
Key Technology
Conformity is not an excuse for Cranial Convalescence




