Message-Id: <200507282104.j6SL4Ib28973@linuxupdserver.utsp.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: 3rd quadlet of header implicitly  changed
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 28 14:05:09 2005
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 

I got a strange problem when trying to sent WRITE request from one node to
another: the 3rd quadlet of header is totally changed on the receiving side.
Because of this, my high-level application can not receive the Write request
at all. But READ request is transferred as normal. What could be the cause
of this strange problem? Is there any CRC in OHCI that implicitly changes
the 3rd quadlet of header? 

Thanks,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




