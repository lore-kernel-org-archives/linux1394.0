From: Olaf Hering <olh@suse.de>
Subject: Re: missing prototypes in branches/linux-2.4/csr.c
Message-ID: <20030902083834.GC25813@suse.de>
References: <20030827145445.GA26455@suse.de> <20030828182902.GO8140@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030828182902.GO8140@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep  2 01:39:15 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, Manfred Weihs <weihs@ict.tuwien.ac.at>

 On Thu, Aug 28, Ben Collins wrote:

> > @@ -20,6 +20,8 @@
> >  #include <linux/string.h>
> >  #include <linux/module.h> /* needed for MODULE_PARM */
> >  #include <linux/param.h>
> > +#include <linux/spinlock.h>
> > +#include <asm/system.h>
> > 
> >  #include "ieee1394_types.h"
> >  #include "hosts.h"
> 
> Is there a direct need for asm/system.h? From what I can see,
> linux/spinlock.h includes it already, so I just want to make sure there
> is some other direct need for asm/system.h before I apply this.

system.h is not needed.

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



