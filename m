Subject: Re: isight
From: Arne Caspari <arnem@informatik.uni-bremen.de>
In-Reply-To: <20030717232223.GD13390@kalmia.hozed.org>
References: <20030717232223.GD13390@kalmia.hozed.org>
Message-Id: <1058909489.14387.37.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 22 14:31:25 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Am Fre, 2003-07-18 um 01.22 schrieb Troy Benjegerdes:
> I just got ahold of an isight, and I'm trying to see if it will work.

> Node[00:1023]  GUID[000a270004068506]:
>   Vendor ID: `Apple Computer, Inc.' [0x080007]
>   Capabilities: 0x0083c0
>   Bus Options:
>     IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(1)
>     LSPD(2) MAX_REC(128) CYC_CLK_ACC(100)
>   Logical Unit Directory 0:
>     Software Specifier ID: 00a02d
>     Software Version: 000102
>     Driver: raw1394 Driver
>     Length (in quads): 1
>   Unit Directory 0:
>     Software Specifier ID: 00a02d
>     Software Version: 000102
>     Driver: raw1394 Driver
>     Length (in quads): 0

This is a DCAM 1.30 camera, so it is not one of those standard
TI-chipset based things. 

I would be really happy to know what chipset is inside of this thing. I
guess Apple does not use a FPGA like lot of the other DCAM camera
vendors do. Would you mind open the case of the camera and have a look
on the chipsets used to build this camera?

 -Arne




