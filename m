Message-ID: <002601ca21bf$af0ceb10$9c03b988@ampex.com>
From: "Li-Juen Hwang" <lwen@ampex.com>
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com><B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com><4A8905F9.4010806@s5r6.in-berlin.de><9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com><4A896409.3090803@s5r6.in-berlin.de><F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
	<006101ca213c$bd127be0$9c03b988@ampex.com>
	<CB86BE0B-171F-450E-95D4-ADB6B79939FE@mhlabs.com>
	<007801ca2155$724790f0$9c03b988@ampex.com>
	<1072C24E-F351-4122-B48D-B69530DABDD6@mhlabs.com>
Subject: Re: performance of 1394b OHCI
Date: Thu, 20 Aug 2009 10:57:29 -0700
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

> 
> Ah. So it is unlikely that anyone besides them is going to be able to  
> provide much guidance. It sounds like the core is parameterized, and  
> that they recommended that you reduce the size of the AT FIFO in the  
> core so that it will not store-and-forward, but will just stream; so  
> you probably need to do that.

    correct, they just suggested us to do it.

> 
> Have they told you whether or not the core supports out-of-order  
> transmit? I don't know if that will help at all, since it only appears  
> to kick in if you get a retry on the current packet.

    no, they don't have out-of-order and they said they would do it soon.
    if out-of-order only kick in on retry, it probably would not help
    much, as you said.
    i hope that's not what 'out-of-order' means.

> 
> It seems like the out-of-order stuff in the OHCI 1.1 spec would allow  
> them to support pipelining the AT FIFO, but it also sounds like they  
> have not done so.

    right, they don't have it.

>>
>>   i'm using OHCI ieee1394 stack. (the old stack, not juju)
>>   My drivers is based on ohci1394.c with lots of improvements
>>   on insert_packet() for AT transmission performance.
> 
> Sorry I don't have more suggestions.

    Your help is deeply appreciated. i've learned a lot.

    Best regards,

    Li-Juen

> 
> Best regards,
> 
> B.J. Buchalter
> Metric Halo
> http://www.mhlabs.com
> 
>



