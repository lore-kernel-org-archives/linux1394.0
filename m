Message-Id: <200502250027.j1P0RlU01089@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: how to keep the iso DMA controller awake?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 24 16:29:18 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
On OHCI 1394 board, the iso DMA controller will go to sleep if  there is no
data to send in one cycle. Then it may take 200-300 us to wake it up. Am I
right? 
If it is true, how to prevent that? I.e is there a way to keep the iso DMA
controller awake even if there is no data for sending? 

Regards,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




