Message-ID: <403E89E9.7060801@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Isochronous Questions
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 16:17:06 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

We do some large chunk of byte data transfers with the isochronous bus. 
We've been noticing that the node topology between send and receive 
nodes can sometimes cause the receive node to not get all of the data. 
My assumption at this point, is that we're getting what we deserve for 
using the isoch xfer, namely it's gauranteed timing, but not gauranteed 
delivery. I want to verify a couple of my assumptions about this though.

1) The droppedPackets argument in an iso receive callback DOES NOT 
account for packets that the bus may have dropped, it only refers to 
packets which were recieved and your application was too slow to respond 
too. Is this correct?

2) If one has multiple nodes recieving the data, just because data 
appears lost on one node, the other node may have received it all. We 
note that our firewire bus analyzer will see all of the data, though our 
Linux box (if its in the right topology) will not. That would explain 
it. Is this a fair assumption?

3) If the sender is sending every cycle, one way to verify the data and 
that packets were not dropped, is once it starts coming, to make sure 
that the cycle counter does not skip. Is this correct?

TIA

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




