Message-Id: <FA46C2A2-ABF6-4890-AD11-556E47DA850D@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
Date: Mon, 17 Aug 2009 15:26:59 -0400
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
	<F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 17, 2009, at 1:52 PM, B.J. Buchalter wrote:

> (IMHO). It seems to me that a better representation would be to have /
> dev files for the local nodes of each Host Bus Adapters (that don't go
> away unless the HBA goes away -- e.g. something like a cardbus card or
> an ExpressCard that has been ejected), and then some sort of
> consistent dev file for each enumerated node (maybe something like /
> dev/fw<guid> and /dev/fw<guid>.<unit>), with the property that the dev

Just to be clear about what I mean:

For HBA:

/dev/fw0	-- (e.g. Firewire bus 0)
/dev/fw1	-- (Firewire bus 1)
...

The for devices:
/dev/fw0090a950000a03be		(for device with guid 0090a950000a03be)
/dev/fw0090a950000a03be.0	(for device 0090a950000a03be, unit 0)
/dev/fw0090a950000a03be.1	(for device 0090a950000a03be, unit 1)
...

Best regards,

B.J. Buchalter
	





