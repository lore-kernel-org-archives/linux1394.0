Message-ID: <3E15C850.8010809@t-online.de>
From: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
MIME-Version: 1.0
Subject: Re: Problems with nForce2 Firewire
References: <3E15B195.9080200@t-online.de> <20030103160503.GM10180@hopper.phunnypharm.org> <3E15BA58.9010404@t-online.de> <20030103165959.GN10180@hopper.phunnypharm.org>
In-Reply-To: <20030103165959.GN10180@hopper.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  3 09:30:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Fri, Jan 03, 2003 at 05:29:12PM +0100, Johannes Deisenhofer wrote:
> 
>>Ben Collins wrote:
>>
>>>>ohci1394: $Rev: 578 $ Ben Collins <bcollins@debian.org>
>>>
>>>
>>>Pretty old. Use the latest code.
>>>
>>
>>Fair enough.
>>
>>I did the same thing with what should be a recent tarball from
>>
>>http://www.linux1394.org/viewcvs/trunk/trunk.tar.gz?tarball=1&rev=733&root=Linux+IEEE-1394
>>
>>BTW, the hardware should be O.K. it works with a certain other operating 
>>system.
> 
> 
> Can you give me the output of /proc/bus/ieee1394/devices?
> 

Note: This is probably my second controller. It works O.K. and
has currently no devices connected. When I had it removed, I
had the same problem, but, IIRC, nothing in /proc/bus/ieee1394/devices
The controller in question has GUID 00e01800:000c5734

--------------- cut here ----------------------
Node[00:1023]  GUID[00601d00000103f2]:
   Vendor ID   : `XEROX CORPORATION' [0x000000]
   Vendor text : `Linux OHCI-1394'
   Capabilities: 0x0083c0
   Tlabel stats:
     Free  : 64
     Total : 23
     Mask  : 0000000000000000
   Bus Options :
     IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
     LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
   Host Node Status:
     Host Driver     : ohci1394
     Nodes connected : 1
     Nodes active    : 1
     SelfIDs received: 1
     Irm ID          : [00:1023]
     BusMgr ID       : [00:1023]
     In Bus Reset    : no
     Root            : yes
     Cycle Master    : yes
     IRM             : yes
     Bus Manager     : yes
--------------- cut here ----------------------





