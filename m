Message-Id: <200411121059.iACAxtF18448@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: about the maximum data packet size
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 12 03:02:08 2004
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Hi,
in the 1394 standard, it says when the speed is 100mb/s, the max asyn. data
packet size is 512 bytes. 
How is it calculated? See, if one packet has to be transmitted in one time
slot (125us), and the time for 
asyn. is 25us. So if we use this simple formula: 100mb/s * 25u s= 2500 bits
= 312.5 bytes, right? 
Then how come the 512 bytes?? The same question for max payload for other
speed?

I am really confused now. Hope someone can give me a hint. 
Thx in adv. 

Regards,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




