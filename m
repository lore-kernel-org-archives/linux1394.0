Message-Id: <200411232108.iANL8ks01242@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
MIME-Version: 1.0
Subject: about bottom half mechanism in ohci1394 interrupt handler
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 23 13:09:05 2004
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

Hi, 
I hope this mail can get some attention from you and the linux1394
community. 

I am a master student in Control Engineering and currently, I am doing my
MSc project on Firewire. I wanna use Firewire with real-time os -- RTAI,
thus I have to rewrite some part of the current driver stack of Firewire.
One issue is the task handover part -- the top half and bottom half in the
interrupt handler. What i see in the ohci1394 code is, the tasklet is used
for the bottom half. To my understanding, tasklet, as well as other bottom
half mechanisms in traditional Linux is not real-time, since there is no
timing gurantee of when the bottom half task will get running. So, I have
some idea to change this part. One is to merge the bottom half into top
half, then the whole interrupt handler will be finished in the original top
half, which means other interrupts will be blocked for a long time. Another
idea is to run the bottom half as a real-time task in the RTAI space, i.e.
kernel space. Normally, the real-time bottom half task sleeps. When there is
a interrupt, it can be triggered by the top half, via sth, like a semaphore.
The 2nd idea seems more feasible, but the question is how to allocate the
workload to top half and bottom half, or when should the top half stop and
trigger the bottom half? In the current ohci1394 code, the top half only
examines the interrupt event (if we only consider asyn.). Shall I also do
the same allocation in real-time Firewire driver? Can I let the top half do
more, like copying the data out from the dma mapped area? Or, my question
can be, do you have any reason for the current allocation of workload on top
half and bottom half? 

I look forward to your reply. Thank you in advance!
   
Best regards,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




