Message-Id: <5.2.1.1.0.20030925124239.00b1feb0@box.ing.unibs.it>
From: Francesco Gringoli <francesco.gringoli@box.ing.unibs.it>
Subject: sbp2 and raid
In-Reply-To: <20030925064818.GA9778@ca-server1.us.oracle.com>
References: <20030924221645.GP718@phunnypharm.org>
 <5.2.1.1.0.20030924195403.02ad2d90@box.ing.unibs.it>
 <200309242034.h8OKYTbg023669@hirsch.in-berlin.de>
 <20030924221645.GP718@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 25 05:23:15 2003
Content-Type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

has anyone tried software raid on linux with ieee1394 drives?
I did some tests:

1. one controller (nec) and a dvico box
- I get about 17MByte/s (burst write)
- the disc was a 40MB Maxtor
- nothing change with a 40MB Hitachi

2. one controller (nec) and a MAP-63B/C box
- I get about 8MByte/s (burst write)
- the disc was a 60MB Maxtor (the same mechanic/logic
   of the 40MB, so I think the poor result is due
   to the box, thrown away from this point on)

3. one controller (nec) and two dvico box (daisy chain)
- RAID0 modules
- I get the same as point 1 (exactly the same!)
- one disc 40MB Maxtor the other 40MB Hitachi (the boxes
   are those of point 1)

4. one controller (nec) and two dvico box attached to
   the same controller
- same result as point 3 (I think the topology is
   the same, probably the two channels behave
   like two ethernet cable attached to a hub)

5. two controllers (both nec) and two dvico boxes attached
   one per controller
- I get about 33MByte/s: doubled! (again burst write)

About points 3-4: when the test code begins
to write data blocks, both discs keeps working (lights are
blinking). It is a dump test: it opens a fd and
then write ten 10MByte already mallocated blocks with write().
After that I fsync() and keep track of the elapsed time.
Since firewire specs say that the channel
is 400Mb/s I do think that data is transferred to a single
drive faster than the hd drive can write from its internal cache
to the physical disc. So for a while the ieee1394 channel
could be free and let data for the other disc flows inside.
But this does not happen. Idea? What about changing
the data packet length in the ieee1394 layer? (if possible,
I admit I do not know the protocol).
Is there anything related to hd internal cache dimension/
packet length?

About point 5: I think every controller I add would lead to a better 
performance
but motherboard are PCI slot limited... one can try with 4 or 5 controllers,
probably 60MByte/s are achievable. However the ieee1394 architecture
seems to allow what the pure IDE does not (I mean the bus
is not locked until the hd drive has finished its operation:
by the way last tests I did was 18 months ago, is now
something changed [sata?]? I stopped because I began to use scsi raid).

Does anybody know if there are (linux)supported firewire controllers
with two or more INDEPENDENT firewire channels?
So the performances can grow without filling a motherboard
of firewire controllers?

Thanks,
bye
Francesco Gringoli




