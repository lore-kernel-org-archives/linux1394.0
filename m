From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030225211007.A21229@morpheus>
References: <OFB484A6CA.FE5689ED-ONC1256CD9.0003A5CB@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OFB484A6CA.FE5689ED-ONC1256CD9.0003A5CB@guardianit.se>; from Mathias.Sundman@sungard.se on Wed, Feb 26, 2003 at 02:22:15AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 25 18:11:09 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> not because of "unsynchronised crystals". The DV source I=B4m using
> (Sony DVCAM DSR-PD150P or Canopus ADVC-100) is not transmitting
> exactly 7500 packets of data per 8000 cycles. About every third second
> it transmitts either 7499, 7498 or 7501 "data-carrying" packets.
> The rest is empty packets ofcource. When I=B4ve recieved theese
> packets at the other end, I transmit them with a fixed rate of
> empty packets, giving exactly 7500 packets / second.

OK, sounds good.

I think the general model for an IEC 61883 device is that there is a
buffer, of limited size, both in front of the transmitter and behind
the receiver. Each cycle the 1394 layer transmits whatever data is in
the buffer, or an empty packet if the buffer is empty. So the rate at
which full packets are transmitted doesn't depend on the 1394 bus
cycle counter at all; it only depends on how fast the data source
(e.g. the DV tape mechanism) is filling the buffer. It could certainly
be the case that the DV tape mechanism runs off a different timebase
than the 1394 bus, which might be why you are seeing variable packet
rates.

I suspect that the pre-transmission and post-reception buffers in DV
hardware are extremely small (only a few packets). DV equipment is
extremely sensitive to the packet rate; in my experience an error of
more than 0.1% will result in frame corruption very quickly. (e.g. by
over- or under-running the small buffer in the DV device).

> The adjustment I make to protect against underflow seems to
> work fine, but if I=B4m about to overflow and increases
> the distance between the empty packets, once every frame,
> then the picture gets frosen once every second or so.

I am wondering if a better approach might be to correct the rate
mis-match all at once, rather than slowly over a long period of
time... And to drive transmission completely from the buffer, instead
of a cip_n/cip_d algorithm.

The cip_n/cip_d algorithm in dvout.c simulates an "ideal" DV
transmitter (i.e. one in perfect synch with the 1394 bus). We can do
this because the input is a disk file, not a real-time
device. However, in your case the data is coming from a real-time data
source (which is not necessarily in "ideal" synch with 1394). I think
a better idea might be to forget about the "theoretical" cip_n/cip_d
packet rate, and instead run everything off of your internal packet
buffer. i.e. pretend you are a piece of DV hardware; bring incoming
packets into a small buffer; transmit the contents of the buffer on
each 1394 cycle (or an empty packet if the buffer is currently
empty). This should be easy to implement with the rawiso callback
API. I have not tried this approach myself, but I would hope that it
performs better than the "ideal" cip_n/cip_d method when dealing with
real-time DV hardware...

> WHY?! Is what I=B4m trying to do not supposed to work, or am I doing
> something wrong? The first thing I can think of is the timestamp.
> Do I have to handle that any diffrent when I mess with the empty
> packets?

IIRC the rules for DV timestamps are as follows:

- the CIP header of the first packet in each frame must contain a
valid timestamp. In all other CIP headers the timestamp field is zero.

- if the first packet in a frame is empty, then the next data-carrying
packet must contain a valid timestamp in the CIP header

- a "valid" timestamp is equal to the 1394 cycle number on which the
packet will be transmitted, PLUS an offset (the "syt offset"
parameter). The purpose of this offset is supposedly to compensate for
latency in the 1394 xmit/recv hardware. Values in the range of 3-5
cycles work best for me.

- I think most high-order bits of the cycle number are disregarded, so
a valid timestamp only needs to have the correct lower 4 bits (I think)

You can read dv1394.c in the ieee1394 SVN sources for our "known-good"
timestamp algorithm.

Regards,
Dan



