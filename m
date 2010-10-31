Date: Sun, 31 Oct 2010 11:43:54 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: remove unnecessary atomic allocation
In-Reply-To: <tkrat.b5cc824b42bc3b10@s5r6.in-berlin.de>
Message-ID: <tkrat.9b5be8b1ac0b4d71@s5r6.in-berlin.de>
References: <tkrat.b5cc824b42bc3b10@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 31 Oct, Stefan Richter wrote:
> +static void ar_context_init(struct ar_context *ctx,
> +			    struct fw_ohci *ohci, u32 regs)
>  {
>  	struct ar_buffer ab;
> +	int i;

i shouldn't be there, it is an artefact from experiments.
-- 
Stefan Richter
-=====-==-=- =-=- =====
http://arcgraph.de/sr/




