From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311133748.A6055@morpheus>
References: <20030311120226.A5821@morpheus> <NDBBLGIKBJENLAMOLFHGOENFBKAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGOENFBKAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Tue, Mar 11, 2003 at 10:10:14AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 10:38:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
> Assume for simplicities sake, and for arguments sake (making a simple
> argument?) ;-) that the audio subsystem is running at the default sample
> rate for Jack - 48KHz. 1394 Iso cycles are running at 8KHz, which means that
> for each Iso cycle we expect to send something close to 6 bytes of data.

That's correct. One would hope that most AMDTP equipment actually does
send *exactly* 6 bytes of data per cycle. But you'll have to check the
spec - I'm not sure AMDTP actually *requires* such an ideal
transmitter, or whether off-the-shelf AMDTP hardware will behave this way.

> My question, not being a coder, is what size is that block? Jack latencies
> are set by the 'period' and 'buffer' parameters that Jack is given when it
> starts. If I run at 44.1KHz, period of 256, and buffers of 2, then I believe
> I get a 3mS latency, and I believe this is the quanta that needs to be
> delivered over the bus. Jack itself doesn't deal with anything smaller..

I replied to my own email about how to work with fixed-size blocks of
audio. (assuming an ideal transmitter that always uses the shortest
possible period of packet sizes, like amdtp.o currently does). The
only problem here is that the block size must be dictated by
AMDTP. e.g. at 44.1KHz, the block size must be 441 samples, or a
multiple of that. It wouldn't be possible to fix the block size at an
arbitrary number of samples, unless you use an intermediate buffer.

> I think this is a great way to get started, but it will fall flat very
> quickly in the studio. I already run 100's of audio channels in Jack. We
> cannot put a single audio channel on a single Iso channel. More likely we
> need a mechanism for connection management that says each PC on the 1394
> network transmits on a single Iso channel, and packs it's audio data into
> the same channel. On the receiving end we need to pull out the pieces of
> audio that go to our applications and ignore the rest.

That would be a neat approach. Do the AMDTP or mLAN specs allow things
like this? I have been assuming that only one stream of audio would be
transmitted on each isochronous channel. If you wanted to invent your
own protocol, you could of course do that also.

> OK, but Jack latencies are on the order of 3mS on my machine, and maybe 26mS
> on most machines, since Jack buffers up a number of samples any way. What I
> think we're trying to do is take 3mS worth of samples and move that as a
> block over the 1394 cable, and reassemble it corrrectly. The individual
> packet sizes as you movve it are not improtant to Jack, only that the 3mS
> worth of data gets reassembled correctly.

That's easy to do with an intermediate buffer. At 48KHz I bet you
could get away with less than 1ms of buffer...

Am I right that pro audio studios prefer 48KHz sampling? I used to
think the 48 vs. 44.1 distinction was purely a marketing move, but now
I understand that 48KHz makes it much easier to divide the samples
into blocks. (in NTSC video, 48KHz is much better, since it turns out
to equal 8008/5 samples per frame, vs. 147147/100 samples per frame
with 44.1KHz audio... DV can provide perfectly-locked sync with 48KHz
audio only)

Regards,
Dan



