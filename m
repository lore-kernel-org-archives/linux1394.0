Message-Id: <200502071409.j17E9SR12925@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: the difference between the two isochronous transmission paths in ohci1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  7 06:20:30 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
the ohci1394 driver shows two different paths for isochronous transmission:
e.g. the one thru "ohci_xmit", "dma_trm_flush" ,"insert_packet", and another
one thru raw1394 iso transmission. What is the difference between these two?
Which one is more effective for isochronous transmission?

Best regards,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




