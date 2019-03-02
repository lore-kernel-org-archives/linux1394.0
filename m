Date: Sat, 2 Mar 2019 12:43:12 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Content of buffer for receive_multichannel ctx in userspace
Message-ID: <20190302034312.GA32460@workstation>
References: <20190205131400.GA25766@workstation>
 <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
 <alpine.DEB.2.21.1902111017450.3243@laptop>
 <3aff700b-0097-184b-dd0a-434d9504a13f@ladisch.de>
 <20190222090351.GA23280@workstation>
 <20190224145552.GA11178@workstation>
 <cf4c69df-3e9c-ae4a-8f4e-594799f288e1@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <cf4c69df-3e9c-ae4a-8f4e-594799f288e1@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Hi,

On Tue, Feb 26, 2019 at 12:43:09PM +0100, Clemens Ladisch wrote:
> Takashi Sakamoto wrote:
> > By the way, I have a question about IT context to handle packets for
> > multiple isochronous channels. In 1394 OHCI specification, the context
> > is not tight coupled to the channels, thus it seems to be possible.
> 
> The IT context's DMA hardware sends (at most) one packet per isochronous
> cycle.  So this is not possible unless packets can be interleaved
> (sample rate below 32 kHz?).

With some investigations and trials, I acknowledged it.

By the way, I mostly finish my work for libhinawa to implement objects to
handle IR/IT contexts with assists of GObject Introspection:
https://github.com/takaswie/libhinawa/tree/topic/iso-ctx

You can see three sample Python 3 scripts.
 - samples/iso-rx-multiple.py
 - samples/iso-rx-single.py
 - samples/iso-tx.py


Thanks

Takashi Sakamoto



