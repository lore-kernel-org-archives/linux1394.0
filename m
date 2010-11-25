Subject: Re: [PATCH v2] firewire: ohci: AR rewrite
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <20101125152645.2cf9a0be@stein>
References: <4CE4E5AD.6060100@ladisch.de>
	<1290396143.24787.1.camel@maxim-laptop> <4CEA73BF.6060400@ladisch.de>
	<1290485181.6743.12.camel@MAIN> <4CEB96D1.6010102@ladisch.de>
	<4CECBDCA.4000208@ladisch.de> <1290676656.4130.14.camel@maxim-laptop>
	<4CEE3897.9060508@ladisch.de>  <20101125152645.2cf9a0be@stein>
Date: Fri, 26 Nov 2010 00:46:26 +0200
Message-ID: <1290725186.31337.1.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2010-11-25 at 15:26 +0100, Stefan Richter wrote:
> On Nov 25 Clemens Ladisch wrote:
> > Maxim Levitsky wrote:
> > > I get the RCODE_BUSY error on the sending node as soon as the receiving
> > > node is put under some load, in addition to 100% load that netcat
> > > produces.
> > > 
> > > Even scrolling in terminal is enough.
> > 
> > When your controller returns ack_busy, it works correctly.  ;-)
> > 
> > > Bumping the buffer size to 64K (as was in my patch) fixes this issue.
> > 
> > On my machine, using more than 24K doesn't improve things, but this is
> > with an idle quadcore and always with a VIA controller involved.
> > 
> > It might be useful to make the buffer size configurable at runtime, but
> > that would belong into a separate patch.
> 
> The AR context tasklets could add more pages when a buffer-full
> condition is encountered, up to a certain maximum.  However, let's keep
> things simple.
> 
> Let's just choose a fixed buffer size, same for both AR contexts, which
> is tuned to a point of diminishing returns (in terms of e.g.
> firewire-net throughput on semi-recent PC hardware with high but not
> extreme CPU load, including interrupt load).
Exactly.
However 16K is too little on my system.
I think that 64K or maybe even 128K is reasonable value.)

Best regards,
	Maxim Levitsky




