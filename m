Subject: Re: iso receive setup
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030711115702.GA2309@localhost>
References: <20030711115702.GA2309@localhost>
Message-Id: <1057953089.12142.1.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 11 12:51:23 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394-devel@lists.sourceforge.net

Are you sure that when you tried with the new "rawiso" and video1394
that the root node was cycle master capable?

What kind of video device is it? We around here have experience with DV,
MPEG2-TS, and Digital Camera. Is it not one of these?

On Fri, 2003-07-11 at 07:57, Arne Caspari wrote:
> Hello all, 
> 
> I have a problem with libraw1394 and isochronous receptions. 
> 
> My device is a video streaming device, so I have to process a lot of data. 
> My first try with raw1394 was to set up isoch reception like the following: 
> 
> raw1394_set_iso_handler( handle, channel, my_iso_handler );
> raw1394_start_iso_rcv( handle, channel );
> 
> where the iso handler basically only copies the data out of the buffer. 
> Now, this approach gives me a lot of dropped packets after a few seconds, so 
> it is not usable for my application. 
> 
> 
> Then I checked out the latest 2.4 branch from the CVS. With this, I tried the following: 
> raw1394_iso_recv_init( handle, my_new_iso_handler, 16000, 3048, channel, 50 );
> raw1394_iso_recv_start( handle, -1, 0, 0 );
> 
> But with this, the handler does not get called. loop_iterate just stucks. 
> 
> 
> I also tried video1394 but also with no success: I can queue buffers, but the WAIT_BUFFER ioctl 
> for this does not return. But If I look at one of the buffers, all data is received. It is just 
>   that neither VIDEO1394_LISTEN_WAIT_BUFFER nor ..._POLL_BUFFER seem to recognize that the buffer 
>   got filled. 
> 
> 
> Has anybody an idea why the reception does not work with raw1394? Has anybody a simple sample code 
> with an irq_interval set which just dumps the received packets? 
> 
> Any help will be greatly appreciated!
> 





