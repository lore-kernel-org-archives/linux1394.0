Message-ID: <4058D9B1.6000300@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: announcement: 1394commander 0.1
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 15:07:10 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Linux1394-user <linux1394-user@lists.sourceforge.net>

I am pleased to announce a new version of 1394commander, which is 
available at http://www.ict.tuwien.ac.at/ieee1394/opensource.html.

This program provides access to the IEEE 1394 bus by use of simple 
commands on the console. For me it is a very useful tool, I use it often 
to perform simple asynchronous transactions, force bus resets etc. And I 
think, it got popular among other 1394 users as well.

The main new feature of this release is the added bus reset handling. 
Now if the application detects a bus reset, it will print a notification 
on the console telling the new generation count, the number of nodes on 
the bus and the new local ID.

 From my point of view all important features are now implemented 
(although I would have some ideas for further improvements).

Have fun with this tool!

Manfred




