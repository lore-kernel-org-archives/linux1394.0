Message-ID: <403E5B1C.2010201@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: 1394a acknowledge codes
References: <200402262032.i1QKWaK0032692@einhorn.in-berlin.de>
In-Reply-To: <200402262032.i1QKWaK0032692@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 12:59:07 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, mknecht@controlnet.com

Stefan Richter wrote:
> One other note: IEEE 1394-1995 and 1394a demand a very specific
> retry policy on ack_busy_{xAB}. Notice the use of "shall"
> throughout the respective sections in the specs. I suppose this
> is not implemented in OHCI hardware and PCILynx hardware, as it
> is task of the transaction layer, not the link layer. So, as long
> as we do not implement it, shouldn't we at least insert a
> HPSB_NOTICE() about any received ack_busy_{xAB}?

No, this retry protocol is done by hardware (AFAIK). Hardware does some 
reties according to the retry protocol specified in IEEE 1394. I am not 
sure, how often it retries, but after a few fails, it will return 
ack_busy_{xAB}.

Manfred




