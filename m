Message-ID: <B24387D33D980A478A2BE113479D3D4644D206@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: RE: ieee1394 and gap count (was Re: sbp2 and gap count)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 00:45:23 2005
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hello Stefan,

> The 1394b hardware I have here, if operating in 1394(a) mode,
> requires a minimum gap count that is higher than given in the
> table in IEEE 1394a. I have not yet figured out why.

That's pretty weird. I couldn't find a difference between a and b 
nodes at this time. If you have more information please let me 
know.

> BTW, there is a misinformation in my old post that you referred
> to:
> | The maximum value of 63 is set automatically after bus
> | reconfigurations (cable connection/ disconnection, which cause
> | always a rapid succession of bus resets) in order to ensure that
> | asynchronous arbitration works even if the maximum allowed
> | physical bus size is reached
> Correction: The gap count is reset to 63 after two bus resets.
> Connection or disconnection of nodes should often cause only a
> single bus reset (due to connection debounce logic introduced by
> IEEE 1394a). It is therefore necessary that the bus manager code
> that implements gap count optimization resets the bus after
> sending the PHY packet, like the spec demands. Else asynchronous
> arbitration may fail after a new node joined the bus. Of course
> the bus manager code has to check for consistent gap count in all
> selfIDs anyway.

Well, this behaviour significatnly changed between IEEE1394 and 
IEEE1394a. I was totally puzzled after reading the paragraph 10.3 
in IEEE1394a that completely replaces the former implementation ;)
I found that the old implementation wasn't secure enough and the new
one will work for 1995 devices and A-devices at the same time. The
bus reset after gap count optimization you told is an essential for
this behaviour.

> This additional bus reset after sending the PHY packet has to be
> integrated well with the IRM and node/driver management functions
> of ieee1394's nodemgr.

Yes, that will be the hardest thing to do.

> One more thing: contention for bus manager role has to be performed
> first, at least if we want to be fully compliant to the spec (and
> don't want to stay IRM but wait for bus manager contention phase to
> pass). However it seems that neither OS X nor Windows actively
> contend for bus manager role if their local node is not IRM. I
> never saw them alter BUS_MANAGER_ID on a Linux IRM. Well, maybe
> Linux failed to fulfill the lock request to BUS_MANAGER_ID but I
> believe to remember that there was never such a request coming in.

The order should be IRM and then gap count optimization but besides 
this it should be totally independent I think.

best regards
Matthias



