From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re-allocation of channel and bandwidth after bus reset
Message-ID: <20030725072644.GA9970@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 00:27:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hello!

If I get it right, all nodes doing isoch transaction on the bus have to reallocate 
their resources ( bandwidth and channel ) during the 1000ms after a bus reset. 
Also, other nodes which want to allocate new bandwidth have to wait at least 1000ms 
after a bus reset to do so. 

This leads me to some questions: 

If an application starts up, could it know that there was a bus reset in the last 1000ms? 
( Are the cycles since the last reset counted somewhere ? ). 

If an application registers a bus reset handler with libraw1394, when is this handler called?
Say the application receives one or more isoch streams and processes each packet of these streams 
with raw1394_loop_iterate and with a rather high irq_interval. Now, if there is first the irq 
for the packets and immediately after that a bus reset, which handler will be called first?  
If all queued packets are processed first, how should the application make sure that the 
bus reset handler gets called during the 1000ms interval?

 -Arne





