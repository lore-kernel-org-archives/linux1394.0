Message-Id: <200411212008.iALK8as13837@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: bottom half latency in ohci1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 21 12:13:20 2004
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
currently, i am working on porting current 1394 driver to real-time domain
(RTAI). One interesting question is about the bottom half mechanism in 
current ohci1394--the tasklets. I would like to ask how long the latency
between the top half of the 1394 interrupt handler and the bottom half is
expected to be? 
  
Regards,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




