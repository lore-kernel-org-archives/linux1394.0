From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: support for deterministic control loop bus
Message-ID: <20030805191640.A5050@morpheus>
References: <3F2FBF13.8050804@cis.saic.com> <1060096854.2451.153.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1060096854.2451.153.camel@dell>; from kberg@pobox.com on Tue, Aug 05, 2003 at 08:20:54AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 16:17:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bgothard@cis.saic.com
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kberg@pobox.com) wrote:
> > real-time deterministic vehicle and payload control. Does the IPv41394 
> > (RFC 2734 )( or other protocols) support deterministic udp algorithms, 
> > does it use the isochronous portion of the 1394 bandwidth?  Does anyone 
> 
> > know if the HW 1394 systems support zero-copy DMA? If these are true 
> 
> I believe the raw-iso API is zero-copy.

Yes, rawiso is zero-copy, and provides quite good latency for
isochronous operations. (typically on the order of a few milliseconds)

The limiting factor will be the latency of handling interrupts and
waking up the user-space application. The standard Linux kernel does a
very good job in most situations, but it is not a true real-time OS so
there are no guarantees. If you encounter trouble you may want to look
at the special kernels that are modified for true real-time guarantees
(e.g. RTLinux).

Regards,
Dan



