From: Jose Sanchez <joseos@okstate.edu>
Subject: Re: Programming using the firewire interface
Message-id: <3EA4828B.7080203@okstate.edu>
MIME-version: 1.0
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
 <3EA46823.3030408@okstate.edu> <1050955957.12519.35.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 21 14:46:03 2003
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>

Hi, I restarted my computer and insmod ohci1394 "attempt_root=1" and now 
this is the output of devices:

Node[00:1023]  GUID[0814436100000ecc]:
  Vendor ID: `Unknown' [0x080028]
  Capabilities: 0x000000
  Bus Options:
    IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(32) CYC_CLK_ACC(255)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 000100
    Length (in quads): 0
Node[01:1023]  GUID[0814436100000e0f]:
  Vendor ID: `Unknown' [0x080028]
  Capabilities: 0x000000
  Bus Options:
    IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(32) CYC_CLK_ACC(255)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 000100
    Length (in quads): 0
Node[02:1023]  GUID[0814435300000494]:
  Vendor ID: `Linux OHCI-1394' [0x004063]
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
    BusMgr ID       : [02:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : yes

But I still can not see images with coriander with the examples programs 
I got it to work (I see the images of the two cameras).

Regards,

Jose

Dan Dennedy wrote:

>On Mon, 2003-04-21 at 17:52, Jose Sanchez wrote:
>  
>
>>Hi, as I told you before I was able finally to make the programs run, 
>>but I can't any image in my computer.  I tried running in GNOME and in 
>>KDE and I have no images neither with the examples problems netheir with 
>>the program Coriander...
>>
>>The problems is that I don't see any error message in the shell window.
>>
>>    
>>
>It is because it is waiting for isochronous video data that never
>arrives. Ideally, a program would wait for some time, and if no data
>arrives, then generate an error, but that is not the case at the moment
>for libdc1394. 
>Anyways, why aren't you receiving data? Because the camera was not told
>to start transmitting. The command to issue that is built into the
>libdc1394 examples, and there are buttons in the Coriander UI. Another
>reason, more likely, is that the root 1394 node is not cycle master
>capable. Try loading the ohci1394 module with "attempt_root=1" at the
>end. You can use gscanbus to view the bus topology and issue bus resets
>until you see your linux box or other cycle master capable (CMC) device
>of becoming root. /proc/bus/ieee1394/devices tells you if a certain node
>is CMC.
>
>
>
>  
>





