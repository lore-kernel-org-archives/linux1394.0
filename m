Message-ID: <464C24F7.2@s5r6.in-berlin.de>
Date: Thu, 17 May 2007 11:48:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to tune subaction gap of async packet transfer?
References: <45BA5CFD.6070900@joow.be>	<45BB27AF.7030007@s5r6.in-berlin.de>	<45BB2D67.7030608@joow.be>	<45BB4A33.4070206@s5r6.in-berlin.de>
	<464B647E.2060208@ampex.com>
In-Reply-To: <464B647E.2060208@ampex.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net

Li Juen Hwang wrote:
> what i found is there is a ~90 us subaction gap after we (the target) send
> an async packet (payload 4k) on the bus.

4k payload?  Looks like S800 1394b.  Note that 1394b repeater nodes (but
I don't think leaf nodes) require much larger arbitration gaps when in
1394a arbitration mode than 1394a repeaters do.  This means you cannot
use 1394a's table of gap counts anymore if a non-leaf 1394b node is present.

If the bus consists only of 1394b nodes with Beta capable PHY ports,
then it will operate with the more scalable BOSS arbitration.  The gap
count will have no effect then.

Also note that Linux' 1394 stack (the old one, not the new alternative
one) is limited to packet sizes of PAGE_SIZE which is typically 4k,
including packet headers.  This is an implementation issue with ohci1394.

> It is probably because the initiator
> (as root, cycle master and bus manager) always sends a PHY config. packet
> with gap_count 9, though i'm not very sure.

Check what's in the self ID packet.  Gscanbus can shows you the self ID
packets from the last bus reset, i.e. there had to be one bus reset
after a gap count optimizing PHY packet was broadcast.

> I wonder if we (the target) can effectively reduce that long gap by sending
> a PHY with smaller gap_count as a non bus manager?

It's possible but not compliant to IEEE 1394.

BTW, sending a gap count optimizing PHY packet is easy:
$ echo p 0x00450000 | 1394commander
(1394commander has been renamed to firecontrol early this year.)
-- 
Stefan Richter
-=====-=-=== -=-= =---=
http://arcgraph.de/sr/



