From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: raw1394 bandwidth allocation
Message-ID: <20040128095808.GA8625@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 01:59:28 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hello, 

I am curious whether there are plans to add bandwidth allocation code to the raw1394 module. 

I have already included bandwidth allocation code to my userspace code but there are reasons 
why it should go into the module: 

If the application crashes, there is no reliable way to free the resources the app has previously 
allocated. If you then restart the application, it will deny to open the device again because of 
low bandwidth. 

The raw1394 application could free the bandwidth if the fd gets closed. This would at least allow 
the application to be started again. 

The drawback of this approach would be that a device is streaming data without having the bandwidth 
allocated ( but this is the current situation with most linux devices anyway ). 

Any comments are welcome - I would be going to implement code for bandwidth allocation into raw1394 if 
there are no reasons against. 


 -Arne






