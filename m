From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Root node
Message-ID: <20030807094552.GA17715@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 02:47:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hello!

I know there was some discussion about how the root node on the bus is determined. 
I spent some time trying different (DCAM) cameras with linux and always get the 
problem that the camera or a dump firewire hub are going to be the root node. 

I remember that some time ago, there was a parameter "attempt_root" for the 
ohci1394 module, but it seems to be disappeared. 

Is there a way to tweak ohci1394 to get a better handling of the root node? 


 -Arne





