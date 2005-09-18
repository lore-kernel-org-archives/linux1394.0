Message-ID: <432D18E3.70900@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] vfree() after irqrestore
References: <20050901115408.51a1c0d5.unrau@papillon.ru>
In-Reply-To: <20050901115408.51a1c0d5.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 18 00:37:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Unrau Alexander <unrau@papillon.ru>

Unrau Alexander wrote on 2005-09-01:
> Without this patch I receive:
> 
> Badness in smp_call_function at arch/i386/kernel/smp.c:565
>  [dump_stack+30/32] dump_stack+0x1e/0x20
>  [<c010400e>] dump_stack+0x1e/0x20
>  [smp_call_function+222/256] smp_call_function+0xde/0x100
>  [<c011435e>] smp_call_function+0xde/0x100
>  [flush_tlb_all+42/64] flush_tlb_all+0x2a/0x40
>  [<c011423a>] flush_tlb_all+0x2a/0x40
>  [remove_vm_area+75/112] remove_vm_area+0x4b/0x70
>  [<c01b74cb>] remove_vm_area+0x4b/0x70
>  [__vunmap+120/272] __vunmap+0x78/0x110
>  [<c01b7568>] __vunmap+0x78/0x110
>  [vfree+42/64] vfree+0x2a/0x40
>  [<c01b762a>] vfree+0x2a/0x40
>  [pg0+278815379/1068778496] raw1394_release+0x203/0x433 [raw1394]

Could you resend the patch, this time as inline text or as plaintext 
attachment?

I already had a look at it but am not competent to comment on it, nor 
have I means to test it.
-- 
Stefan Richter
-=====-=-=-= =--= =--=-
http://arcgraph.de/sr/



