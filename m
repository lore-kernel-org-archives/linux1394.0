Message-ID: <43E8BE01.3090302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC 4/4] firewire: add mem1394
References: <1138919238.3621.12.camel@localhost>	 <1138920185.3621.24.camel@localhost>	 <20060205004327.78926498.akpm@osdl.org>	 <C815B7F7-75F9-404A-9358-FD6E3E08699A@mac.com>	 <43E5D599.5040503@s5r6.in-berlin.de> <1139308693.25972.6.camel@localhost>
In-Reply-To: <1139308693.25972.6.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 07:31:20 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Kyle Moffett <mrmacman_g4@mac.com>, Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Sun, 2006-02-05 at 11:38 +0100, Stefan Richter wrote:
> 
>>Well, mem1394 does indeed not expose local memory. OTOH, ohci1394 does 
>>so if running with the default options. 
> 
> But only to *other* machines on the firewire bus.

Yes, correct.

>>Since sbp2 is the only 
>>beneficiary of physical DMA (besides obscure applications for which 
>>specialized kernels are acceptable), I am planning to try dynamic 
>>physical DMA filtering for sbp2, i.e. create a 3rd way to run ohci1394: 
>>Allow physical DMA to nodes which contain SBP-2 targets, disallow to all 
>>other nodes.
> 
> I don't see much sense in that. Then as an 'attacker', I just emulate a
> harddrive and get physdma access again, no?

Sure, a remote node could implement an SBP-2 target to get behind such 
filtering. (At least one SBP-2 target implementation is available under 
GPL.) I am aware of that. :-)
-- 
Stefan Richter
-=====-=-==- --=- --===
http://arcgraph.de/sr/





