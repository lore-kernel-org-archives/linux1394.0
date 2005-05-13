Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <48d5310c1c2a361e07a86b94b3cca51e@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Preemptible Kernel
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 13 10:41:23 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

We experience conditions where with lots of reading and writing on the 
isoch bus, we stall on the xmit context. I'd like to figure this out.

One question I have is if others are using the Preemptible Kernel 
option when compiling their kernels/drivers? Does/should this option 
have any effect either way on the behavior of the 
ieee1394/ohci1394/raw1394 drivers?

TIA

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




