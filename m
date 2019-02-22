Date: Fri, 22 Feb 2019 18:03:51 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Content of buffer for receive_multichannel ctx in userspace
Message-ID: <20190222090351.GA23280@workstation>
References: <20190205131400.GA25766@workstation>
 <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
 <alpine.DEB.2.21.1902111017450.3243@laptop>
 <3aff700b-0097-184b-dd0a-434d9504a13f@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <3aff700b-0097-184b-dd0a-434d9504a13f@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Hi Clemens,

On Mon, Feb 11, 2019 at 08:47:40AM +0100, Clemens Ladisch wrote:
> > I have some difficulty to handle any packet cross boundary of the end
> > of buffer chunk...
> 
> I think you need a separate buffer for a single packet.  In the
> completion handler, copy data into that buffer, until you reach the end
> of either the packet or the chunk.  Repeat until you have reached the
> end of the chunk.

Thanks for the advice. I added more work implementation for
Packet-per-buffer and Multichannel mode of IR context in this remote
repository.
https://github.com/takaswie/libhinawa/tree/topic/iso-ctx

In 'samples' directory, you can see working Python 3 samples for
HinawaFwIsoRxSingle and HinawaFwIsoRxMultiple classes. The former is for
Packet-per-buffer mode, and the latter is for Multichannel mode.

However, the script for multichannel mode doesn't work expectedly. In
my plan, packets in chunks are processed by way below:

A chance for I/O:

      chunks
   +----------+
 0 | <-pkt0-- | -> queueing
   +----------+
 1 | pkt1> | <| -> queueing
   +----------+
 2 | > | <pkt2| (left as is)
   +----------+ <-completed
 3 |          |
   +----------+
 4 |          |
   +----------+
 5 |          |
   +----------+
 6 |          |
   +----------+

Next chance for I/O:

      chunks
   +----------+
 0 |          |
   +----------+
 1 |          |
   +----------+
 2 | > | <pkt2| -> queueing
   +----------+
 3 | ---> | <-| -> queueing
   +----------+
 4 | pkt3-> |<| -> queueing
   +----------+
 5 | --pkt4-- | -> queueing
   +----------+
 6 | > | <pkt5| (left as is)
   +----------+ <-completed

However, as long as I tried, I see change of content in chunk 2 between the
two I/O chances.

In UAPI of firewire-cdev, I can see:

"A packet near the end of a buffer chunk will typically spill over into the
next queued buffer chunk.  It is the responsibility of the client to check
for this condition, assemble a broken-up packet from its parts, and not to
re-queue any buffer chunks in which as yet unread packet parts reside."

Although I understand it OK to left unprocessed chunk for next chance of I/O,
it actually looks against the above.

I should copy the content of last chunk for each I/O operation, or
suspect any program mistake?

Furthermore, the timing of release for I/O polling block depends on the size
of mapped page frame. In the worst case, the application can receive one
I/O chance only. I can see this situation in committed sample script...

On Mon, Feb 11, 2019 at 08:47:40AM +0100, Clemens Ladisch wrote:
> Takashi Sakamoto wrote:
> > By the way, do you know any userspace application as examples of
> > multichannel (buffer-fill) mode?
> 
> I am not aware of any; it looks you are the first.

Mmm, it's a tough work...


Thanks

Takashi Sakamoto



