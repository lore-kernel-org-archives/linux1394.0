Message-ID: <44FD8156.4080109@s5r6.in-berlin.de>
Date: Tue, 05 Sep 2006 15:53:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>
	<200609031154.23602.dan@dennedy.org>
	<44FB5ECC.8010708@s5r6.in-berlin.de>
	<200609042351.16962.dan@dennedy.org>
	<44FD71D6.9060408@s5r6.in-berlin.de>
In-Reply-To: <44FD71D6.9060408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I did
...
> prefer an expression that is more obvious to dummies like me. E.g.
> 	(addr < CSR_REGISTER_BASE ||
> 	 addr >= CSR_REGISTER_BASE + CSR_SPEED_MAP_END)
> 
> Plus further expressions if desired to other areas, like IIDC.
...

Or just addr < CSR_REGISTER_BASE.

As mentioned in the other post, write and lock access could be denied at
some CSRs below CSR_REGISTER_BASE + CSR_CONFIG_ROM, for device safety.
But without selective protection above CSR_REGISTER_BASE +
CSR_SPEED_MAP_END, the overall benefit would be rather questionable.
-- 
Stefan Richter
-=====-=-==- =--= --=-=
http://arcgraph.de/sr/



