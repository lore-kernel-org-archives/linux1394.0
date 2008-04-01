Subject: Re: [2.6 patch] drivers/firewire/: cleanups
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <47F299F1.7000908@s5r6.in-berlin.de>
References: <20080330232210.GN28445@cs181133002.pp.htv.fi>
	<47F299F1.7000908@s5r6.in-berlin.de>
Date: Tue, 01 Apr 2008 17:09:44 -0400
Message-Id: <1207084184.6913.5.camel@gaara.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Adrian Bunk <bunk@kernel.org>, linux1394-devel@lists.sourceforge.net

On Tue, 2008-04-01 at 22:24 +0200, Stefan Richter wrote:
> Adrian Bunk wrote:
> > This patch contains the following cleanups:
> > - #if 0 the following unused structs:
> >   - fw-transaction.c:fw_low_memory_region
> >   - fw-transaction.c:fw_private_region
> >   - fw-transaction.c:fw_csr_region
> >   - fw-transaction.c:fw_unit_space_region
> > - remove the following unused EXPORT_SYMBOL's:
> >   - fw-card.c:fw_core_add_descriptor
> >   - fw-card.c:fw_core_remove_descriptor
> >   - fw-iso.c:fw_iso_context_create
> >   - fw-iso.c:fw_iso_context_destroy
> >   - fw-iso.c:fw_iso_context_start
> >   - fw-iso.c:fw_iso_context_queue
> >   - fw-iso.c:fw_iso_context_stop
> 
> Committed to linux1394-2.6.git.  Thanks,

All these symbols were exported deliberately, as part of the in-kernel
firewire api.  Of course, the only in-kernel user of this API is the
fw-sbp2 driver, which doesn't use these symbols.  For example, an IP
over firewire driver will need the add/remove descriptor functions.  But
I guess we can un-un-export those symbols if/when we write suchs a
driver.

cheers,
Kristian





