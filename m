Message-ID: <59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
Date: Mon, 2 Jul 2007 12:40:09 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 6/6] firewire: fw-sbp2: preallocate command ORB and page
	table
In-Reply-To: <tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>
	<tkrat.d38eecdf453c8f84@s5r6.in-berlin.de>
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/1/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> to avoid allocations in the hot path.
>
> This also fixes a typo in the size argument of
> dma_unmap_single(...page_table...).
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> The diffstat is a little bit on the plus side, mostly because
> deallocations (or precisely, DMA unmappings) occur twice:
> In device removal path and in failure cases of the device addition path.
> Maybe we should unify these paths.

I'm not a big fan of this.  It's going to be harder to implement the
multiple command orb/doorbell scheme, and I don't really think that
the kmalloc is a performance problem.  Best case, it will lower the
cpu load a little bit during high volume IO but not affect throughput,
worst case it won't be noticeable at all.  Also, reusing the orb is
more messier compared to just allocating a new one.  And if the
kmalloc really is a performance problem, we should look into using a
circular buffer of orbs allocated out of a page, permanently mapped
for outgoing dma, much like how we do the dma handling for ohci.

cheers,
Kristian



