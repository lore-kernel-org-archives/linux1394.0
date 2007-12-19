Subject: Re: [PATCH] firewire: fw-ohci: v3 Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712191300l59e05f60w4ca1c69ce4033e12@mail.gmail.com>
References: <1198048358.2797.10.camel@pisces.mit.edu>
	<59ad55d30712191300l59e05f60w4ca1c69ce4033e12@mail.gmail.com>
Date: Wed, 19 Dec 2007 16:08:48 -0500
Message-Id: <1198098528.14423.2.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2007-12-19 at 16:00 -0500, Kristian Høgsberg wrote:
> 
> Very nice.  One last thing: now that we don't allow queueing packets
> from interrupt context, we don't have to allocate the descriptor pages
> GFP_ATOMIC.

Yeah, I was thinking that too, but unfortunately it's not possible:
ohci->lock might be held during the call, which disables interrupts and
means that GFP_ATOMIC is required.

-David





