Subject: Re: IRQ rate for DV
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021024161254.GO25518@phunnypharm.org>
References: <20021024153902.GN25518@phunnypharm.org>
	<Pine.LNX.4.44.0210241649260.1740-100000@jeckle.adv> 
	<20021024161254.GO25518@phunnypharm.org>
Message-Id: <1035494085.734.61.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 14:23:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Matthew Spencer <mxs@adv.sonybpe.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2002-10-24 at 12:12, Ben Collins wrote:
> 
> Not sure. I had thought that DV was supposed to use the buffer-fill
> interrupt instead of the per-packet interrupt. I don't think 400
> interrupts per frame is reasonable. That's ~12000 a second, right? (we
> are talking about video frames, right?)
> 
Matthew has not indicated if he is using raw1394, video1394, or dv1394.
I believe raw1394 uses buffer-fill mode, but I don't know the details,
and it must be getting an interrupt with each packet because libraw1394
is making a callback for each individual packet. Meanwhile, plenty of
users have been capturing with raw1394 for a long time with no
issues--usually, they are the ones you never hear from, but
occassionally you read their comments on slashdot :-/

I know video1394 does use buffer fill mode with the ability to work with
many packets per buffer. It gets nasty because you then have to deal
with packet split across buffers because you never know when an empty
packet arrives. libdv comes with a utility called dvconnect that uses
video1394 for capture. It ought to generate far fewer interrups.

dv1394 uses packet-per-buffer, but there is the option whether to
receive an interrupt, and this is what I have been toying with lately as
well as dma scatter/gather and dbc continuity check.






