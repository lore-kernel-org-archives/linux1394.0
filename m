In-Reply-To: <44A112F8.50104@s5r6.in-berlin.de>
References: <20060627015211.ce480da6.akpm@osdl.org>
	<44A112F8.50104@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v623)
Message-Id: <6019a8e7463a2cd6ee436e03071c65bd@bga.com>
From: Milton Miller <miltonm@bga.com>
Subject: Re: x86_64-mm-ieee1394-early.patch  (was Re: 2.6.17-mm3)
Date: Tue, 27 Jun 2006 21:57:17 -0500
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andi Kleen <ak@suse.de>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>


On Jun 27, 2006, at 6:15 AM, Stefan Richter wrote:
> From the patch:
> || +/* Try to register 1394 early to get the DMA engine running for
> debugging purposes */
> || +#ifndef MODULE
> || +fs_initcall(ohci1394_init);
> || +#else
> || module_init(ohci1394_init);
> || +#endif
> ...
>
> Perhaps it doesn't matter, but shouldn't it rather be a
> subsys_initcall(ieee1394_init)?

and the #ifdef MODULE is not necessary, init.h detects building for
a module and coverts all *_initcall to module_init.

milton




