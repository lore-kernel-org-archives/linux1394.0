From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030213190442.C7768@morpheus>
References: <OFD4B3C751.A7B6818F-ONC1256CCC.007F2BDF@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OFD4B3C751.A7B6818F-ONC1256CCC.007F2BDF@guardianit.se>; from Mathias.Sundman@sungard.se on Fri, Feb 14, 2003 at 12:27:32AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 13 16:05:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> So, I did an attempt to use the other write-blocking API,
> which felt much more straight-forward for this application.
> But, I got stuck on this: How do I know on what cycle the
> packet will be tranmitted, so I can set the CIP timestamps?

That's the problem with the simple write-blocking API - there is no
foolproof way for raw1394 to determine the cycle number! In the
callback API you *always* get a correct cycle number. In the
write-blocking API it would be possible to get an *approximate* cycle
number but it wouldn't be accurate enough for DV timestamps.

I know the callback API is a little awkward, but it will give you much
better performance and fewer dropped packets than the write-blocking
API. I recommend that you give the callback API one more try - you'll
need to buffer up IP packets that come in, then release them to
raw1394 from the packet handler. You can return RAW1394_ISO_DEFER from
the handler if no packets are available yet.

I will also send you my dv1394io code, which uses a buffering scheme
like this with the callback API.

Regards,
Dan



