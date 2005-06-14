Message-Id: <200506141338.j5EDcbK31079@linuxupdserver.utsp.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: remote isochronous resource allocation
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 14 06:39:24 2005
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

HI, all, 

I am just trying to implement isochronous resource allocation between two
nodes: one normal node and one manager.
 Strange problem: the read and lock of "channel" are quite ok, but the read
of "bandwidth" fails eveytime. 
According to the OHCI spec, the access to these registers are handled
directly by physical response unit, and that's proved
since I didnt see any message printed from the interrupt handler. But why
the read of "bandwidth" fails? 

Btw, the same code works quite well on local, ie. the manager is local node.


Looking forward to comments and/or suggestions. 

Zhang Yuchen, MSc. Student
Control Lab.
Faculty of Electrical Engineering
University of Twente 
The Netherlands




