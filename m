Date: Sat, 23 Jan 2010 19:16:18 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B5B18D6.9030101@s5r6.in-berlin.de>
Message-ID: <alpine.DEB.1.10.1001231831420.29113@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de> <4B5976DF.4020301@ladisch.de>
	<alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
	<alpine.DEB.1.10.1001231224320.23926@org-pc51.fy.chalmers.se>
	<4B5B18D6.9030101@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-973276049-1264270586=:29113"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-973276049-1264270586=:29113
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit


> This is because there is always at least one self ID complete event to
> be handled at the end of the pci_probe.
>
> Actually, bus_seconds needs to be aligned with the cycle time only
> 1. when the fw_ohci instance starts up --- or more precisely, when the
>    very first cycle start packet during the lifetime of the fw_ohci
>    instance was received,
> 2. when a cycleInconsistent event happened,
> 3. when a bus manager wrote to our Bus_Time CSR (not implemented yet).
>
> Your method to do it in bus_reset_tasklet(), i.e. after self ID complete
> events, covers 1. and 2. under most circumstances but does not seem 100%
> correct to me.

Ok.  One thing that I forgot to say was that I did not really know where 
inside bus_reset_tasklet it should be put.  Is that the issue?

Except for that, the idea was to not bump the time if cycle_time and 
bus_seconds agree (which would be most of the cases), and otherwise move 
it forward.  Still it is not guaranteed to move forward in case cycle_time 
moved back inside either 0-63 or 64-127.  This goes along the lines of 
your radical idea below, in that bus_time as a concept to me feels as a 
bit unreliable.

> - - - - - - - - - - - - - - -
>
> Anyway.  Here comes another radical idea how to deal with bus_seconds:
>
> What if we simply remove all of the cycle64seconds and bus_seconds
> related code from the stack?  The only consumer is --- and from what I
> can tell, ever will be --- the Bus_Time CSR response handler.
>
> IEEE 1394 says that read/write support of this CSR is mandatory for
> cycle master capable nodes.  However, did anybody ever hear of anyone
> requiring this register?
>
> The ieee1394 driver implements read/write support of it but neither
> ohci1394 nor pcilynx update it when Cycle_Time overflows.
>
> firewire-core's read support (though currently buggy) is utterly useless
> as long as there is
>  - no write support in firewire-core,
>  - no bus manager present which updates Bus_Time when the cycle master
>    role is handed over to a different node.
>
> While it is generally advisable to implement what the spec demands,
> there also always has to be considered whether the implementation
> efforts are really worth it.
>
> BTW, the spec does not /require/ bus managers to set Bus_Time.  Hence,
> applications simply cannot rely on useful contents in Bus_Time even if
> they see a bus manager present on the bus.  So, this CSR seems pretty
> useless to me.

For my purposes, I won't need it.  However, if one decides to keep it, it 
could be interesting to make it possible to get the full bus_time 
information through the ioctl_get_cycle_timer call.

Cheers,
Håkan
--276953968-973276049-1264270586=:29113--



