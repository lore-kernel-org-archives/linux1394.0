From: Ben Collins <bcollins@debian.org>
Message-ID: <20030324161226.GO29859@phunnypharm.org>
References: <20030324145409.GA4608@control2.indigita.com>
Mime-Version: 1.0
In-Reply-To: <20030324145409.GA4608@control2.indigita.com>
Subject: Re: [PATCH] fix highlevel read/writes across address space boundaries
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 08:20:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 24, 2003 at 06:54:09AM -0800, Jim Radford wrote:
> Hi All,
> 
> Highlevel writes across separately allocated but contiguous address
> spaces lead to corruption in both 2.4 and 2.5.  This patch, against
> 2.4, fixes it for me.
> 
> -Jim
> 
> BTW, Would you accept a patch that converts the hpsb_address_ops read
>      and write functions (like arm_read, etc.) to accept a u8* instead
>      of a quadlet_t*?  They generically get passed non byte aligned
>      buffers with non mod 4 lengths.  On some architectures, like arm,
>      you can't even dereference u32 pointers like this without checking
>      first or you will get silent memory corruption, so I think it
>      is misleading to call them quadlet_t*.

How about accepting void *, and we can cast a local var to u8*. This
will make it easy for callers to pass any sort of pointers without
casting, and we take on the responsibility of doing the casting.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



