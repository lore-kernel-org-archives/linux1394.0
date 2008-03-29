Message-ID: <47EE3E7C.3030100@s5r6.in-berlin.de>
Date: Sat, 29 Mar 2008 14:05:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 4172] video camera not recognized in 2.6; works in 2.4
References: <20080329115330.8CEB611D108@picon.linux-foundation.org>
In-Reply-To: <20080329115330.8CEB611D108@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

(quoting in full for linux1394-devel)

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=4172
> ------- Comment #44 from piergiorgio.sartor@nexgo.de  2008-03-29 04:53 -------
> (In reply to comment #43)
> 
>>> We are talking about the OHCI 1.0 machine, I guess.
>> I.e. TSB12LV23
> 
> Yep, exactly.
> 
>> Please also provide kernel messages from the following:
>>
>> # echo -1 > /sys/module/firewire_ohci/parameters/debug
>>
>> Then plug in the camera, then the disk (only one at a time).
> 
> For the camera I can see:
> 
> AR evt_bus_reset, link internal
> AR evt_bus_reset, link internal
> firewire_ohci: node ID not valid, new bus reset in progress
> AR evt_bus_reset, link internal
> firewire_ohci: 2 selfIDs, generation 4
> selfID 0: 807f0882, phy 0 [p..] S100 gc=63 +0W Lci
> selfID 0: 817f8c74, phy 1 [-c-] S400 gc=63 -3W Lc
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> AT ack_complete, phy config packet, 01c50000
> AR evt_bus_reset, link internal
> AR evt_bus_reset, link internal
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: giving up on config ROM for node id ffc0 (returned 17)
> 
> Detaching the camera:
> 
> AR evt_bus_reset, link internal
> firewire_ohci: 1 selfIDs, generation 7
> selfID 0: 807f8c56, phy 0 [---] S400 gc=63 -3W Lci
> 
> Attaching the SBP2 (this is the Symbios one, I've also 2 from Initio I did not
> tested since long time):
> 
> AR evt_bus_reset, link internal
> AR evt_bus_reset, link internal
> firewire_ohci: node ID not valid, new bus reset in progress
> 
> That's it, here it stops.

Thanks.  Strange that

   - no further self ID complete event follows (or at least, is not
     detected by the driver) after the "node ID not valid" condition,

   - it happens after the 2nd or the 1st "node ID not valid" condition,
     depending on whether the disk or the camera is connected.  The
     disk is perhhaps one of the kind which internally has two PHYs,
     so this may be a possible cause for the difference to the camera.

There are always(?) two evt_bus_reset before "node ID not valid", so we 
may have perhaps missed a proper self ID complete event due to some 
timing(?) issue.
-- 
Stefan Richter
-=====-==--- --== ===-=
http://arcgraph.de/sr/



