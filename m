Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings for
	iso packets
Mime-Version: 1.0 (Apple Message framework v1084)
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4DC960B2.40406@ladisch.de>
Date: Tue, 10 May 2011 14:36:41 -0400
Message-Id: <D927C2AC-13DD-40F3-A25F-51BBC22DA706@mhlabs.com>
References: <4DC960B2.40406@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net


On May 10, 2011, at 11:58 AM, Clemens Ladisch wrote:

> (But then nobody uses non-coherent architectures anyway.
> Oh, and just by the way:
> B.J., are you using ARM7 or ARMv7?

Yeah -- they make that really confusing, don't they!

It is ARMv7-A (Cortex-A8).

> Which CPU?

It is a Cortex-A8

> Does your arch define CONFIG_ARM_DMA_MEM_BUFFERABLE?)

Yes.

Best regards,

B.J. Buchalter
	





