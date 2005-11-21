Message-ID: <43825393.2010602@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: "SLAB: cache with size 352 has lost its name"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 21 15:10:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

the message "SLAB: cache with size 352 has lost its name" is appearing 
in my syslog since end of October. I believe it started after I switched 
from Linux 2.6.14-rc5 to Linux 2.6.14-git3. The message is logged when 
either eth1394 or sbp2 is bound to a node entry. I suspect that other 
high-level drivers are affected too but I don't have hardware to test.
-- 
Stefan Richter
-=====-=-=-= =-== =-==-
http://arcgraph.de/sr/



