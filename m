From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: iso receive setup
Message-ID: <20030711115702.GA2309@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 11 04:58:23 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello all, 

I have a problem with libraw1394 and isochronous receptions. 

My device is a video streaming device, so I have to process a lot of data. 
My first try with raw1394 was to set up isoch reception like the following: 

raw1394_set_iso_handler( handle, channel, my_iso_handler );
raw1394_start_iso_rcv( handle, channel );

where the iso handler basically only copies the data out of the buffer. 
Now, this approach gives me a lot of dropped packets after a few seconds, so 
it is not usable for my application. 


Then I checked out the latest 2.4 branch from the CVS. With this, I tried the following: 
raw1394_iso_recv_init( handle, my_new_iso_handler, 16000, 3048, channel, 50 );
raw1394_iso_recv_start( handle, -1, 0, 0 );

But with this, the handler does not get called. loop_iterate just stucks. 


I also tried video1394 but also with no success: I can queue buffers, but the WAIT_BUFFER ioctl 
for this does not return. But If I look at one of the buffers, all data is received. It is just 
  that neither VIDEO1394_LISTEN_WAIT_BUFFER nor ..._POLL_BUFFER seem to recognize that the buffer 
  got filled. 


Has anybody an idea why the reception does not work with raw1394? Has anybody a simple sample code 
with an irq_interval set which just dumps the received packets? 

Any help will be greatly appreciated!


 -Arne



