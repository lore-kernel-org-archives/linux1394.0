From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Simple keyboard send app is looping...
Message-ID: <20030122143402.A5117@morpheus>
References: <20030122005825.A2439@morpheus> <NDBBLGIKBJENLAMOLFHGKELFBAAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGKELFBAAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Wed, Jan 22, 2003 at 11:11:46AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 11:35:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Mark -

>    In the streaming case, assume that I must have the lowest latency
> possibly. My goal being that I must get the data to the other machine in as
> close to real-time as possible. How do I start the transmit operation?
> Should I use a value of 1 for prebuffer packets?

The two most effective ways to reduce transmission latency are:

1. Use a small buffer - i.e. a small value for "buf_packets" in
raw1394_xmit_init(). The only problem with a small buffer is that it
makes underflow more likely. I recommend starting at a value around
5-10 - which will probably cause underflows - and then try higher
values until you stop seeing underflows.

(raw1394 notifies you of a buffer underflow by passing a non-zero
value of "dropped" to your packet handler)

"buf_packets" is in units of isochronous packets. There are 8000
packets per second, so your maximum latency will be approximately:
buf_packets * 0.125 milliseconds

e.g. with buf_packets = 100 the maximum latency would be 12.5 msec.

Note that the OHCI card internally buffers a couple (1-3) packets, so
the maximum latency you would actually see is more like
(buf_packets+3)*0.125 msec

2. Set "irq_interval" to a small value (1 is good).

Prebuffer doesn't really matter. In fact, I recommend setting
prebuffer equal to buf_packets, so that the entire buffer is queued
before transmission starts. Otherwise you'll underflow
immediately. (in a streaming application, usually the buffer should
remain *almost full* at all times)...


Low-latency reception is easy - just set irq_interval to 1 in
raw1394_iso_recv_init().

Regards,
Dan



