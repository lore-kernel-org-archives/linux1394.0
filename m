Message-Id: <200501081119.j08BJpE09036@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: my understanding about isochronous transmission
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan  8 03:20:13 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,all
according to the book <<Firewire System Architecture>> 2e, "Node wishing to
perform isochronous transfers must first obtain an isochronous channel
number via the CHANNELS_AVAILABLE register", and "isochronous nodes must
access the BANDWIDTH_AVAILABLE register to request the bandwidth needed to
perform their isochronous transfers." To my understanding, these two are
needed for Isochronous Resource Management, BUT not necessary for
isochronous transmission. In other words, one node can win the isochronous
arbitration and do some isochronous transfers, even it didnt access the
CHANNELS_AVAILABLE and BANDWIDTH_AVAILABLE.  Like what I see in raw1394.c,
in handle_iso_send, nothing is done for "allocation of a channel number and
bandwidth" before calling the hpsb_send_packet. 

Did I miss anything? I would like to have your feedback / comments, cuz this
is important for part of my running thesis. 
Thank you in adv.  

Rgrds,
Zhang Yuchen
MSc Student
Control Engineering Group
University of Twente
The Netherlands
 




