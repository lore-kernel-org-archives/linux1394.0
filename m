From: Bill Fink <billfink@mindspring.com>
Subject: Re: image capture and hubs
Message-Id: <20030620181148.3e98733a.billfink@mindspring.com>
In-Reply-To: <1056139038.9714.7186.camel@stevek>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	<200306181721.49592.Daniel.A.Christian@NASA.gov>
	<20030618211736.33b83385.billfink@mindspring.com>
	<200306191510.48364.Daniel.A.Christian@NASA.gov>
	<20030620154214.3796e204.billfink@mindspring.com>
	<1056139038.9714.7186.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 20 15:12:05 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Daniel.A.Christian@NASA.gov, mattp@lsil.com, linux1394-devel@lists.sourceforge.net

On 20 Jun 2003, Steve Kinneberg wrote:

> Please tryout the attached patch.  I think it'll fix your problem.  This
> patch applies against revision 966 of the linux-2.4 branch.  If it works
> for you, I'll apply it to SVN.  Hopefully, this patch will work and
> there'll be no more need for "hitting the reset button" in gscanbus and
> hoping to get lucky.

I think it's an improvement but I can't say for certain.  When my
Sony media converter is initially powered off, and then subsequently
powered on, gscanbus has given me a good topology and everything has
worked fine over 5 tries of loading the drivers.

However I still have a problem when the Sony media converter is powered
on before loading the drivers, although this may be a separate problem
from Dan's hub problem.  When I do this the topology is:

                        Sony
                        Media
                        Converter
                          |
                          |
                        Linux
                        OHCI-1394
                          |
                          |
                        LaCie
                        FireWire
                        Disk

Bus resets do not have an affect on the topology.  Here's the info
from /proc/bus/ieee1394/devices in this case:

Node[00:1023]  GUID[00d04b20204027a1]:
  Vendor ID: `' [0x000000]
  Capabilities: 0x000000
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(64) CYC_CLK_ACC(255)
Node[01:1023]  GUID[003065fffeeb324a]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 0
    Nodes active    : 3
    SelfIDs received: 0
    Irm ID          : [63:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : yes
    Root            : no
    Cycle Master    : no
    IRM             : no
    Bus Manager     : no
Node[02:1023]  GUID[08004603004e90a4]:
  Vendor ID: `Sony' [0x080046]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(32) CYC_CLK_ACC(100)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 010001
    Driver: raw1394 Driver
    Length (in quads): 0

The info for Node[00:1023], the LaCie FireWire disk, is messed up
(compare it with a later working case below).  Sometimes the
"cat /proc/bus/ieee1394/devices" wouldn't show all the nodes, and
sometimes the cat would just hang.  Perhaps this is because the
Linux OHCI-1394 node indicates it is "In Bus Reset".  Another
possible oddity is that the info for the Sony media converter
says the Length (in quads) is 0 (although it also says this for
the working case).

In this broken case, running rescan-scsi-bus.sh never discovers
the LaCie FireWire disk.  Even turning off the Sony media converter
doesn't help at this point, although the topology from gscanbus
looks fine.  The only way to get back to a working state then
is to rmmod the drivers down to and including ohci1394, and then
reloading them (with the Sony media converter turned off).

When the Sony media converter is initially powered off, and then
powered on after the drivers have been loaded, the output from
"cat /proc/bus/ieee1394/devices" is:

Node[00:1023]  GUID[00d04b20204027a1]:
  Vendor ID: `LaCie Group SA  ' [0x00d04b]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: LaCie Group SA   [00d04b] / LaCie 1394 Disk drive LUN 0  [000000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 8
Node[02:1023]  GUID[003065fffeeb324a]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [02:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : no
Node[01:1023]  GUID[08004603004e90a4]:
  Vendor ID: `Sony' [0x080046]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(32) CYC_CLK_ACC(100)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 010001
    Driver: raw1394 Driver
    Length (in quads): 0

And then both the Sony media converter and LaCie FireWire disk both
work fine.

						-Bill



