Message-ID: <42EB329D.8070805@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: PL-3507 IDE HDD box not identified
References: <Pine.LNX.4.60.0507300329530.22325@kepler.fjfi.cvut.cz>
In-Reply-To: <Pine.LNX.4.60.0507300329530.22325@kepler.fjfi.cvut.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 30 00:58:56 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Martin Drab <drab@kepler.fjfi.cvut.cz>

Martin Drab wrote:
> I have an USB/FW IDE HDD box (Aluminum UE350A to be specific) which uses 
> Prolific PL-3507 chip and it is not properly identified when connected 
> over FireWire (USB works). When plugged it results in this (with 
> 2.6.13-rc3-git4):
> 
> [  461.097383] ieee1394: Error parsing configrom for node 0-00:1023
> [  461.097511] ieee1394: Node changed: 0-01:1023 -> 0-02:1023
> [  468.312820] ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e000000a0]
> [  468.319516] ieee1394: unsolicited response packet received - no tlabel match

This single unsolicited response shortly after a bus reset may
indeed be unsolicited. When the local node is IRM, it issues a
broadcast write request announcing the broadcast channel. Some
devices respond to broadcast writes even though IEEE 1394 forbids
it. Anyway, this is not related to the login failure but I thought
I mention it anyway.

> [  468.320498] scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
> [  491.122594] ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> [  491.122919] sbp2: probe of 0050770e000000a0-0 failed with error -16
> [  491.131981] scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
> [  385.308975] ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> [  385.309709] sbp2: probe of 0050770e000000a0-0 failed with error -16

The "Error logging into SBP-2 device" is resposible for the unit
not being added as a disk device.

> and that's all. Where's the problem?

Many PL-3507 based products contain bad firmware. Check whether
yours has a chip revision whose firmware can be updated and try get
hold of the contained firmware's revision number versus the latest
availabe Prolific firmware's revision number.

If you have a proper firmware and the problem persists, enable
CONFIG_IEEE1394_VERBOSEDEBUG to check the traffic until the login
failure.

> P.S.: Please CC me on answers, since I'm not subscribed.

It would be polite to subscribe.
-- 
Stefan Richter
-=====-=-=-= -=== ====-
http://arcgraph.de/sr/



