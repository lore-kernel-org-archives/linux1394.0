From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: iso receive setup
Message-ID: <20030715131609.GA17255@localhost>
References: <20030711115702.GA2309@localhost> <1057953089.12142.1.camel@dan> <20030712194147.A19149@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030712194147.A19149@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 15 06:17:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan, 

Shame on me, the error was that the updated modules were not installed correctly and 
I had no proper error handling at the raw1394_iso_recv_start() calls. 

Now it seems to run just fine! 

Thank you all for the linux 1394 stack which looks fine to me. It took much more efforts 
to write a Windows WDM driver for my device than it took me to get it working with Linux. 


 -Arne


Reply to the mail from Dan Maas (dmaas@maasdigital.com):

> I think the problem is your call to iso_recv_start():
> 
> raw1394_iso_recv_start( handle, -1, 0, 0 );
> 
> it should be:
> 
> raw1394_iso_recv_start( handle, -1, -1, -1);
> 
> (if you pass 0 for tag_mask, you won't receive any packets because
> that selects no tags for reception! In general, pass -1 for any
> parameter you don't know or care about...)
> 
> Also try passing -1 for irq_interval (and try 1 if -1 doesn't work). I
> am cleaning up this code right now but either -1 or 1, or both, should
> work.
> 
> 16000 is rather large for buf_packets. 4000 or fewer will require less
> memory and perform just as well.
> 
> Don't use the old iso API (set_iso_handler/start_iso_rcv). It has no
> way of detecting dropped packets, and is not zero-copy. rawiso has
> both of these features, plus higher and more robust performance in
> general.
> 
> Regards,
> Dan



