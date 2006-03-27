From: Brent Casavant <bcasavan@sgi.com>
Reply-To: Brent Casavant <bcasavan@sgi.com>
Subject: ISO receive drops first packet
Message-ID: <20060327185648.U72605@chenjesu.americas.sgi.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 27 17:30:08 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I'm encountering an anomaly during ISO reception that I hope somebody
else can validate, or tell me I'm crazy.

I wrote a test program to send and receive a file via ISO packets.
I've cabled two 1394b cards back-to-back to perform this testing,
transmitting from one and receiving on the other, in the same system.

I'm using PACKET_PER_BUFFER mode and irq_interval=0 at the receiver,
and buf_packets=1 at the transmitter, only to simplify debugging.

The strange behavior I observe is that the receive handler will not
be called until at least one packet arrives at the receiving end
without the sync bit set.  After such a packet is received, all
remaining packets are received as expected.

To be clear, the following packet sequence seems to cause incorrect
behavior:

	Packet	Sync set?	Receive handler invoked?
	1	Yes		No
	2	No		Yes
	3	No		Yes
	...	...		...
	
Whereas this sequence seems to invoke "correct" behavior (from
the perspective of the test program waiting to see a sync bit set
before processing packet contents):

	Packet	Sync set?	Receive handler invoked?
	0	No		Yes
	1	Yes		Yes
	2	No		Yes
	3	No		Yes
	...	...		...

It seems that changing the sense of the sync bit (i.e. setting *sy=0
for the first packet, *sy=1 for the rest) would solve this problem,
but I don't see such a behavior documented anywhere.  Do I require
enlightenment?

This is with top-of-tree libraw1394 and Linux 2.6.16-rc6.

Thanks,
Brent Casavant

-- 
Brent Casavant                          All music is folk music.  I ain't
bcasavan@sgi.com                        never heard a horse sing a song.
Silicon Graphics, Inc.                    -- Louis Armstrong



