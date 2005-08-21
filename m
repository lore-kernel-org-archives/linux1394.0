Message-ID: <4308BD77.4000305@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: connecting two linux boxes with firewire
References: <17160.11321.601780.451363@cargo.ozlabs.ibm.com>	<4308440D.1030901@s5r6.in-berlin.de> <17160.31259.20412.954445@cargo.ozlabs.ibm.com>
In-Reply-To: <17160.31259.20412.954445@cargo.ozlabs.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 21 10:45:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Paul Mackerras <paulus@samba.org>

Paul Mackerras wrote:
> Stefan Richter writes:
>>>A missing ack is a lowlevel problem.
> Which is the message that indicates the ack was missing?

It was ack=0x3 in "ohci1394: fw-host0: Packet sent to node 1 tcode=0x4
tLabel=0 ack=0x3 spd=0 data=0x00000000 ctx=0". The "ack" here is not the
real IEEE 1394 acknowledge code but rather the packet event code from
the OHCI 1.1 spec, table 3-2, or drivers/ieee1394/ohci1394.h.

I think we should add a log message to ohci1394 or ieee1394 which alerts
users if such low-level problems are repeatedly encountered. So far we
see it only if "excessive debug output" was enabled and the reader
managed to look up the event codes.

> Is this likely to be some problem at the ohci1394 level?

It occurs very probably below that at the PHY level, i.e. the physical
media access.

>>Even G4--G5--harddisk or G5--G4--harddisk may make a difference.
>>Is the harddisk a 1394a device (i.e. not 1394b)?
>
> How would I tell?

All commonly available FireWire 400 devices contain 1394a hardware.  Of
course all FireWire 800 devices are 1394b hardware. There are only a
few obscure special-purpose 1394b devices that use links or PHYs which
are slower than S800.

> Are the 1394 standards available anywhere?

IEEE 1394 and its a and b amendment are available from your local 
standards documents dealer. But they are neither cheap nor a pleasant 
read. In fact they cannot be comprehended in a human being's lifetime 
without secondary literature; and there is only one: Don Anderson's 
"FireWire System Architecture", 2nd ed. (should be read first before 
reading of the specs is even considered). This book does not cover 1394b 
though. The OHCI 1.1 spec (which does not deal with 1394b either) is 
available at no cost:
http://developer.intel.com/technology/1394/download/ohci_11.htm
http://www.microsoft.com/whdc/system/bus/1394/OHCI.mspx

Here is a stray draft of an as yet unreleased OHCI 1.2 which was
updated for 1394b:
http://ftp.se.kde.org/pub/vendor/microsoft/bussys/1394/OHCI/Draft_Specs/

[and from the other post]
>>A missing ack is a lowlevel problem. avt_missing_ack is also the cause 
>>for the "Error parsing configrom for node..." messages in your log. It's 
>>a bit strange that the G4 and G5 work separately with a FireWire 
>>harddisk though. What if you connect G4--harddisk--G5?
> 
> That works, interestingly, and I can read and write the G5's memory
> from the G4.

It is possible that one or both 1394b adapters in the G4 or G5 contain
buggy PHY chips, or the PHY chips get too hot (but that should only
result in intermittent problems), or the boards slightly exceed electric
tolerance, or there are simply bad cables.

I have a no-name 32-bit PCI 1394b card which does not work correctly
unless an 1394a node is added to the bus. I suspect it's because my
card's PHY implements 1394b BOSS arbitration incorrectly.
http://www-s.ti.com/sc/psheets/sllz015a/sllz015a.pdf

>>Furthermore it is possible to suppress our (slightly buggy) IRM code by 
>>"modprobe ieee1394 disable_irm=1" before any other 1394 driver is loaded.
> 
> I did try using disable_nodemgr on one end earlier, but that didn't
> help.  Should I use disable_irm=1 on just one end, or on both?

disable_nodemgr and disable_irm both suppress the IRM routines, i.e. 
high-level bus managing routines. Doing that on one of the two nodes 
would prevent the "Current remote IRM is not 1394a-2000 compliant,
resetting..." loop from happening. But neither parameter would help with 
the underlying evt_missing_ack problem , i.e. with the bus's inability 
to get packets delivered.

Anyway, the reset loop is a bug. Does my little patch prevent it? It 
would be nice if you'd test it while only the G4 and G5 are connected at 
the then non-functional bus, without any of the above parameters. There 
would still be no contact, "Error parsing configrom..." etc. but the 
"Current remote IRM..." resets should cease after a few retries.
-- 
Stefan Richter
-=====-=-=-= =--- =-=-=
http://arcgraph.de/sr/




