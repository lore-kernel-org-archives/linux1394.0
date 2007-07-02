Subject: Re: [PATCH 1/3 update] firewire: fw-sbp2: fix DMA mapping of S/G
	tables
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <tkrat.91f0f98865e0b2a4@s5r6.in-berlin.de>
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
	<46893D66.1090001@s5r6.in-berlin.de>
	<tkrat.baf05b9df4958a6a@s5r6.in-berlin.de>
	<tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
	<59ad55d30707021229k7fa94185j25adb7adbcb22fe0@mail.gmail.com>
	<tkrat.91f0f98865e0b2a4@s5r6.in-berlin.de>
Date: Mon, 02 Jul 2007 16:22:52 -0400
Message-Id: <1183407772.30611.32.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On Mon, 2007-07-02 at 22:07 +0200, Stefan Richter wrote:
> - The CPU must not touch the buffer after it was DMA-mapped.
>   - The size argument of dma_unmap_single(...page_table...) was bogus.
>   - Move a comment closer to the code to which it refers to.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> 
> Update:  Map the whole sizeof(orb->page_table).
> 
> Left for another patch 'cause I'm too numb for it today:
>    - Replace after-the-fact fw_memcpy_to_be32() by immediate
> cpu_to_be32().
>    - Annotate __be32 members in ORBs and page tables.

Looks good, thanks.
Signed-off-by: Kristian Høgsberg <krh@redhat.com>




