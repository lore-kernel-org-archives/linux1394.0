Message-ID: <47F299F1.7000908@s5r6.in-berlin.de>
Date: Tue, 01 Apr 2008 22:24:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [2.6 patch] drivers/firewire/: cleanups
References: <20080330232210.GN28445@cs181133002.pp.htv.fi>
In-Reply-To: <20080330232210.GN28445@cs181133002.pp.htv.fi>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@kernel.org>
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net

Adrian Bunk wrote:
> This patch contains the following cleanups:
> - #if 0 the following unused structs:
>   - fw-transaction.c:fw_low_memory_region
>   - fw-transaction.c:fw_private_region
>   - fw-transaction.c:fw_csr_region
>   - fw-transaction.c:fw_unit_space_region
> - remove the following unused EXPORT_SYMBOL's:
>   - fw-card.c:fw_core_add_descriptor
>   - fw-card.c:fw_core_remove_descriptor
>   - fw-iso.c:fw_iso_context_create
>   - fw-iso.c:fw_iso_context_destroy
>   - fw-iso.c:fw_iso_context_start
>   - fw-iso.c:fw_iso_context_queue
>   - fw-iso.c:fw_iso_context_stop

Committed to linux1394-2.6.git.  Thanks,
-- 
Stefan Richter
-=====-==--- -=-- ----=
http://arcgraph.de/sr/



