Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030226221244.A23412@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	 <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	 <20030226221244.A23412@morpheus>
Message-Id: <1046317914.1894.57.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:05:12 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mark Knecht <markknecht@attbi.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 22:12, Dan Maas wrote:
> Of course, there are applications that need to handle bus resets more
> gracefully. This is something I need to work on with rawiso.
> Currently, if a bus reset happens during transmission, the only thing
> you can do is iso_stop() and iso_start() again. I know the IEC 61883
> spec describes how to recover successfully from a bus reset, I just
> haven't implemented it yet.

If you take into consideration proper Connection Management Procedures
and want to keep that in user space for the applications to control,
which I think is a good thing, then its definitely not a simple matter
of waking DMA. For example, I implemented a big part of CMP in the
dv1394d video server and had to deal with bus resets. For one, we 
allocate channel with the IRM--yipee! dv1394d manages multiple
peer-to-peer connections using the IRM to select the next available
channel. Then, it uses the plug control registers to tell the target
devices their channels and increment their connection counters.

Upon a bus reset, according to CMP, all of these management resources
are reset and this process must be repeated, so restoring a restoring a
stream transmission could potentially be using a different channel
requiring a reconfiguration of the iso transmission. Therefore, upon bus
reset, I suspend transmission on dv1394, do the CMP, and restore
transmission with dv1394 using whatever channel is selected. Moreover,
it works across multiple ports (in the true 1394 sense of the term) and
handles bus reset for each independently.

It's quite slick! I can have 2 analog converters on a single bus with
independent clips playing to each, unplug one, and the other restarts
(with interruption). Then, if I plug the converter back in, it restarts
the second, and commences playback on the first unit from where it left
off. With converters on independent ports/busses, of course there is no
interruption. This is all assuming ohci1394 properly handles bus reset
and does not get into the state where it does not see any nodes, which
is all too often :-(. 

Mark, I think you should the above interesting info in the context of
mLAN connection management and handling multiple audio streams.





