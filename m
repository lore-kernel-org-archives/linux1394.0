From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: How to break a isochronous transmission clean?
MIME-Version: 1.0
Message-Id: <200311181152.22043.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 18 02:53:06 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
After two days of testing how i could break an persistent Connection I decided 
to ask this mailinglist. With persistent I mean, that one Node is already 
sending isochronous packets but the other node should abort receiveing 
datapackets. At the moment I start isochronous operation by calling 
raw1394_start_iso_rcv. Then I call raw1394_loop_iterate  as long as I want to 
listen to the "datastream". Then I thought I only must call 
raw1394_stop_iso_rcv to stop receiving. But it seems stop_iso_rcv is calling 
loop_iterate many times to empty the buffer.? Is there any possibility to 
stop the operation immediately?

Please help
Thanks
Alois




