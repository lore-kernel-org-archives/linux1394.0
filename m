From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: clean up on crash broken
Message-ID: <20030416114345.B31493@morpheus>
References: <200304151031.29711.Daniel.A.Christian@NASA.gov> <200304151230.14002.Daniel.A.Christian@NASA.gov> <20030415194006.GF16706@phunnypharm.org> <200304151307.32431.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
In-Reply-To: <200304151307.32431.Daniel.A.Christian@NASA.gov>; from Daniel.A.Christian@NASA.gov on Tue, Apr 15, 2003 at 01:07:32PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 08:44:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Christian <Daniel.A.Christian@NASA.gov>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

* Dan Christian (Daniel.A.Christian@NASA.gov) wrote:
> I don't have problems if the camera is un-plugged before the driver is 
> removed.  I can remove video1394 and raw1394 without problems.  The 
> fault happens when ohci1394 and/or ieee1394 is removed.

This is the exact same crash I am seeing. OOPS on loading or unloading
ohci1394 when anything is attached to the bus.

There is *definitely* a bug in 2.4's nodemgr. Probably a memory
management bug (freeing something too early), judging from my own
oopses. Who has been working on nodemgr.c lately?

Dan - for now, a work-around is to not have anything connected to the
bus when loading or unloading the modules. Another thing that helps is
to apply the patch that Jim Radford recently posted to this list (the
one that changes back-off behavior of bus resets). This is definitely
a bug in our linux1394 code.

Regards,
Dan

> >>EIP; f89a8cfc <[ieee1394]nodemgr_free_unit_directories+2c/80>   <=====
> Trace; f89aae77 <[ieee1394]__kstrtab_fill_async_lock_resp+17/1f>
> Trace; f89a92a6 <[ieee1394]nodemgr_remove_node+56/80>
> Trace; f89abee0 <[ieee1394]__kstrtab_hpsb_iso_wake+6dd/625d>
> Trace; f89aae77 <[ieee1394]__kstrtab_fill_async_lock_resp+17/1f>
> Trace; f89aac96 <[ieee1394]__ksymtab_dma_region_init+6/8>
> Trace; f89a9a2b <[ieee1394]nodemgr_remove_host+db/100>
> Trace; f89a62dd <[ieee1394]highlevel_remove_host+2d/70>
> Trace; f89bade0 <[ieee1394]hl+9118/1f398>
> Trace; f89a5d6d <[ieee1394]hpsb_remove_host+1d/70>



