From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: PL-3507 IDE HDD box not identified
Message-ID: <Pine.LNX.4.60.0507300329530.22325@kepler.fjfi.cvut.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 29 18:40:32 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have an USB/FW IDE HDD box (Aluminum UE350A to be specific) which uses 
Prolific PL-3507 chip and it is not properly identified when connected 
over FireWire (USB works). When plugged it results in this (with 
2.6.13-rc3-git4):

[  461.097383] ieee1394: Error parsing configrom for node 0-00:1023
[  461.097511] ieee1394: Node changed: 0-01:1023 -> 0-02:1023
[  468.312820] ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e000000a0]
[  468.319516] ieee1394: unsolicited response packet received - no tlabel match
[  468.320498] scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
[  491.122594] ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
[  491.122919] sbp2: probe of 0050770e000000a0-0 failed with error -16
[  491.131981] scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
[  385.308975] ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
[  385.309709] sbp2: probe of 0050770e000000a0-0 failed with error -16

and that's all. Where's the problem?

Thanks,
Martin

P.S.: Please CC me on answers, since I'm not subscribed.



