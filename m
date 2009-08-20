Message-ID: <007801ca2155$724790f0$9c03b988@ampex.com>
From: "Li-Juen Hwang" <lwen@ampex.com>
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com><B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com><4A8905F9.4010806@s5r6.in-berlin.de><9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com><4A896409.3090803@s5r6.in-berlin.de><F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
	<006101ca213c$bd127be0$9c03b988@ampex.com>
	<CB86BE0B-171F-450E-95D4-ADB6B79939FE@mhlabs.com>
Subject: Re: performance of 1394b OHCI
Date: Wed, 19 Aug 2009 22:17:00 -0700
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="utf-8"; reply-type=response
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

thanks for quick reply, see my comments in-line.

> On some of the TI Links, you need to enable out-of-order at transmit.
> 
> What LLC are you using?

    It's called "FireLink Extended 1394b LLC IP core" implemented by DAP
    as FPGA based on a TI Phy and run on Xilinx Virtex 440 PLB bus.

> 
>>    What i'd like to know are
>>    1. if anybody have async performance data at Link layer for me to
>> reference?
>>    2. does OHCI mandate Link layer sending and waiting for ack one  
>> packet
>>        a time?
> 
> Are you using the Linux OHCI Firewire stack, or do you have your own  
> driver for the OHCI?

    i'm using OHCI ieee1394 stack. (the old stack, not juju)
    My drivers is based on ohci1394.c with lots of improvements
    on insert_packet() for AT transmission performance.

    Thanks.

    Li-Juen


> 
> Best regards,
> 
> B.J. Buchalter
> 
> 
>



