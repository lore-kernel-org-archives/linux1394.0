From: Jose Sanchez <joseos@okstate.edu>
Subject: Re: Programming using the firewire interface
Message-id: <3EA31436.70607@okstate.edu>
MIME-version: 1.0
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
 <3EA18F3D.4090603@okstate.edu> <20030419221005.B18167@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 12:43:04 2003
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>, linux1394-devel@lists.sourceforge.net

Hi, I installed libdc1394 and libraw1394, modprobe ohci1394 and 
ieee1394. Then I tried to run the examples and got this problem opening 
video1394.

linux:/home/jose/Documents/libdc1394-0.9.1/examples # ./dc1394_vloopback
CAMERA INFO
===============
Node: 1
CCR_Offset: 15728640x
UID: 0x0814436100000e0f
Vendor: Unibrain        Model: Fire-i 1.2

CAMERA INFO
===============
Node: 2
CCR_Offset: 15728640x
UID: 0x0814436100000ecc
Vendor: Unibrain        Model: Fire-i 1.2

(dc1394_capture.c) unable to open video1394 device /dev/video1394/0
dc1394_capture.c: Not a directory
unable to setup camera- check line 442 of dc1394_vloopback.c to make sure
that the video mode,framerate and format are supported
: Illegal seek
is one supported by your camera

Should I install something else, I also run testlibraw and seems to be 
working:

linux:/home/jose/Documents/libdc1394-0.9.1/examples # testlibraw
successfully got handle
current generation number: 1
1 card(s) found
  nodes on bus:  3, card name: ohci1394
using first card found: 3 nodes on bus, local ID is 0, IRM is 0

doing transactions with custom tag handler
trying to send read request to node 0... completed with value 0x69a61a11
trying to send read request to node 1... completed with value 0xffffffff
trying to send read request to node 2... completed with value 0xffffffff

using standard tag handler and synchronous calls
trying to read from node 0... completed with value 0x90eb1a11
trying to read from node 1... completed with value 0xffffffff
trying to read from node 2... completed with value 0xffffffff

testing FCP monitoring on local node
got fcp command from node 0 of 8 bytes: 01 23 45 67 89 ab cd ef
got fcp response from node 0 of 8 bytes: 01 23 45 67 89 ab cd ef

polling for leftover messages

What else should I install or configure?  

Thanks

Jose

Dan Maas wrote:

>>dc1394_control.h:28:32: libraw1394/raw1394.h: No such file or directory
>>    
>>
>
>You need to install libraw1394. Either install it as a package from
>your Linux distro, or download and compile the latest version from our
>SVN repository (http://www.linux1394.org).
>
>Regards,
>Dan
>  
>





