From: Ben Collins <bcollins@debian.org>
Subject: Re: missing prototypes in branches/linux-2.4/csr.c
Message-ID: <20030828182902.GO8140@phunnypharm.org>
References: <20030827145445.GA26455@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030827145445.GA26455@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 28 11:39:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net, Manfred Weihs <weihs@ict.tuwien.ac.at>

> @@ -20,6 +20,8 @@
>  #include <linux/string.h>
>  #include <linux/module.h> /* needed for MODULE_PARM */
>  #include <linux/param.h>
> +#include <linux/spinlock.h>
> +#include <asm/system.h>
> 
>  #include "ieee1394_types.h"
>  #include "hosts.h"

Is there a direct need for asm/system.h? From what I can see,
linux/spinlock.h includes it already, so I just want to make sure there
is some other direct need for asm/system.h before I apply this.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



