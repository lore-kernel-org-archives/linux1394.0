Message-ID: <3DAD8E2A.3060208@mobileye.com>
From: Eyal Bagon <eyal@mobileye.com>
MIME-Version: 1.0
Subject: Re: debugging IEEE1394
References: <3DA94CE9.3020409@mobileye.com> <20021013210535.GB1002@phunnypharm.org> <3DAD6F5E.9000209@mobileye.com> <20021016135719.GQ5613@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 16 09:06:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

hello
I don't know where to find the version of the ieee1394 but i manage to 
get /proc/bus/ieee1394/device :

mvs-1:/ # cat /proc/bus/ieee1394/devices
Node[01:1023]  GUID[0000000000000033]:
   Vendor ID: `Linux OHCI-1394' [0x000000]
   Capabilities: 0x0083c0
   Bus Options:
     IRMC(0) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
     LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
   Host Node Status:
     Host Driver     : ohci1394
     Nodes connected : 2
     Nodes active    : 2
     SelfIDs received: 2
     Irm ID          : [63:1023]
     BusMgr ID       : [63:1023]
     In Bus Reset    : no
     Root            : yes
     Cycle Master    : no
     IRM             : no
     Bus Manager     : no
mvs-1:/ #


Thanks
Eyal


Ben Collins wrote:
> On Wed, Oct 16, 2002 at 03:53:34PM +0200, Eyal Bagon wrote:
> 
>>I don't have /proc/bus/ieee1394/devices
> 
> 
> What version of the ieee1394 stack are you using?
> 





