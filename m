From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: errorcode after asynchronous transmission
MIME-Version: 1.0
Message-Id: <200403231600.38901.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 23 07:26:36 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,
I solved the problem of registering only 128 kb arm-addresspace. Now I use 
Kernel 2.6 so everything works fine and nothing has to be pached. But once 
again I've got a Problem. I'll do an asynchronous transmission between two 
linux boxes. After raw1394_start_write I'll check the errorcode to decide 
whether it was successfully or not. But I always get the same Errorcode by 
the TagHandler namely 0x0001000A. It doesn't make any difference if there is 
a registered addressspace at the other node or not. Am I doing anything 
wrong?


Thanks for one more help ;-)
Alois




