Message-Id: <200506292020.j5TKKfb22615@linuxupdserver.utsp.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: about IPon1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 13:21:26 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,all,

in the IPon1394 protocol, it specifies that the eth1394 header only includes
the "MAC" address of destination node, so the "MAC" address of source node
is missing. 
Is there any special reason for that? I.e. if I add source "MAC" address to
the header, therefore change the implementation in eth1394.c, will it cause
any other problem?

Thanks for response!

Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




