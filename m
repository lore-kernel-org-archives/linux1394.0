From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: iso receive setup
Message-ID: <20030712194147.A19149@morpheus>
References: <20030711115702.GA2309@localhost> <1057953089.12142.1.camel@dan>
Mime-Version: 1.0
In-Reply-To: <1057953089.12142.1.camel@dan>; from dan@dennedy.org on Fri, Jul 11, 2003 at 03:51:29PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 12 16:42:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Arne Caspari <arnem@informatik.uni-bremen.de>, linux1394-devel@lists.sourceforge.net

I think the problem is your call to iso_recv_start():

raw1394_iso_recv_start( handle, -1, 0, 0 );

it should be:

raw1394_iso_recv_start( handle, -1, -1, -1);

(if you pass 0 for tag_mask, you won't receive any packets because
that selects no tags for reception! In general, pass -1 for any
parameter you don't know or care about...)

Also try passing -1 for irq_interval (and try 1 if -1 doesn't work). I
am cleaning up this code right now but either -1 or 1, or both, should
work.

16000 is rather large for buf_packets. 4000 or fewer will require less
memory and perform just as well.

Don't use the old iso API (set_iso_handler/start_iso_rcv). It has no
way of detecting dropped packets, and is not zero-copy. rawiso has
both of these features, plus higher and more robust performance in
general.

Regards,
Dan



