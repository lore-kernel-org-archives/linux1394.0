Message-ID: <3F7C9A69.1090805@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Incremental Bus Scan
References: <3F7765DB.1010801@bitplanet.net>	 <1064798102.3556.123.camel@dell>  <3F788732.8090707@bitplanet.net>	 <1064868442.6656.265.camel@stevek.sncorp.intranet.com>	 <3F78B162.7030200@bitplanet.net>	 <1064883610.6656.459.camel@stevek.sncorp.intranet.com>	 <3F79BA9A.1000206@bitplanet.net>	 <1064947182.6656.508.camel@stevek.sncorp.intranet.com> <1065045998.6656.569.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1065045998.6656.569.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  2 14:38:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> On Tue, 2003-09-30 at 11:39, Steve Kinneberg wrote:
> 
> > I haven't actually tried it out yet.  I do have an idea in mind for
> > determining what happens when a bus reset is initiated during the 3
> > phases of the bus reset.  Of course this would only test how a given PHY
> > manufacturer implemented their chip.  If I get the chance to do this
> > test, I'll be sure to report the results.
> 
> I've done some testing with initiating bus resets at near the same
> time.  I've attached the code I used for testing.  The end result is
> that there is a moment in time where a second bus reset can be initiated
> but is not actually seen on the bus.
 >
> The key to the testing is the rohci program whose sole purpose is to
> initiate a bus reset at a certain time.  The rohci program takes 2
> parameters: first is the base address of the OHCI chip, second is a time
> offset.  The rohci program directly reads the IsochronousCycleTimer
> register and writes the PhyControl register.  It'll initiate the bus
> reset when the seconds portion of the IsochronousCycleTimer register
> modulo 16 is 0 plus the passed in offset.  This allows for simple
> synchronization with issuing a bus reset from another machine also
> running rohci.  It's not perfect but close enough for this test.

That's a cool idea, I particular like the trick of mapping the OHCI 
controller into user space.  However, the outcome of the experiment is a 
little disappointing...

> Case 1:  Resets very close - rohci with offset of 0x10:
[...]
> Case 2: Resets fairly far apart - rohci with offset of 0x1800:
[...]
> Case 3: Resets at the right time to cause problems - rohci with offset
> of 0x100:
> One bus reset with only the second bus reset initiator having
> initiated_reset set to 1.
> 
> Raw output from node with offset of 0:
> ieee1394: local PHY: 02
> ieee1394: Node 00:  initiated_reset: 1
> ieee1394:     sid: 807f895a
> ieee1394: Node 01:  initiated_reset: 0
> ieee1394:     sid: 813f81d5
> ieee1394:     sid: 81816000
> ieee1394: Node 02:  initiated_reset: 0
> ieee1394:     sid: 827f8c5c
> 
> Basically, this shows that there is a possibility that an updated config
> rom will not be read if the initiated_reset bit is used to determine
> which node need to be checked.

I'm wondering if the self ID generation part of the self ID count 
register was incremented twice in case 3.  The OHCI controller asserts 
the bus reset interrupt throughout the bus reset, tree identify and self 
ID phase, so even if there were two bus resets, only one interrupt would 
be triggered.  If the generation was incremented twice, we could still 
detect that something fishy was going on, and use the catch-all 
mechanism where we re-read all bus info blocks.

> A possible work around to ensure that the initiated_reset algorithm is
> 100% reliable is to have the node that issues a bus reset verify that
> its own initiated_reset bit is set and issue another bus reset if it is
> not.  This is only an idea and should probably be discussed further. 
> Keep in mind that not everyone will do such a reset verification.

Yes, this is a good idea for the situation where we want to make sure 
that remote nodes re-read our config-rom. But as you say, we can't 
expect others to do the same so we may still miss a reset initiated by a 
remote node.  Another mechanism is to use the GASP packet described in 
P1394.1 (the bridging standard) section D1.4.  It is basically the bus 
info block wrapped in a GASP packet.  The (draft) standard doesn't 
specify when to use this packet (it's implementation dependent), but 
suggests it shouldn't be used unless the config rom has changed. 
However, like your work-around, we can't expect other nodes to use this 
packet, so this doesn't solve the problem either.

By the way, the incremental bus scan isn't something I've invented, it's 
in the P1394.1 draft, annex E.  The standard says: "Because these 
methods reduce the asynchronous traffic load on the bus subsequent to a 
bus reset, all nodes are strongly encouraged to implement topology 
analysis based upon self-ID packets."  They don't discuss the problem 
with the missing initiated_reset bit, however.

I've done a litte experiment myself - I used two bus powered development 
boards with the exact same software loaded, a hub to provide power, and 
my pci-lynx based sniffer (http://bitplanet.net/nosy).  My pc-card 
pci-lynx card doesn't provide power, so in the initial setup (hoping the 
ascii art doesn't get trashed in the mail):

   +----------+   +---------+   +--------+   +-----+
   | pci-lynx |---| board 1 |---| board 2|   | hub |
   +----------+   +---------+   +--------+   +-----+

the two boards are unpowered and pci-lynx card only sees itself on the 
bus.  Now, with the sniffer running, I plug board 2 into the hub, so 
that the boards are powered up at exactly the same time and I log the 
traffic during boot-up.  I did the experiment several times, and the 
results were quite consistent: I got two separate bus resets every time, 
and the first board always sent out four quadlet read requests (for bus 
info blocks) before the second reset was triggered.  I'm not sure how to 
explain this, I can only think of electrical propagational delay between 
board 1 and board 2 (4m * 5ns/m = 20ns = 2 instructions at 100MHz... I'm 
not sure if this makes sense), and possibly difference in the clock 
rates.  Anyway, the results were consistent - always two seperate bus 
resets.  Do you have the equipment and time to do a similar experiment 
with the setup you are working on?

Kristian




