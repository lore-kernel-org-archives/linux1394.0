From: Adrian Bunk <bunk@stusta.de>
Subject: Re: RFC: [2.6 patch] ieee1394 cleanup
Message-ID: <20041031232954.GG2495@stusta.de>
References: <20041031213250.GD2495@stusta.de> <20041031212858.GC9684@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20041031212858.GC9684@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 31 15:37:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sun, Oct 31, 2004 at 04:28:58PM -0500, Ben Collins wrote:

> Need to leave the csr1212 files alone. csr1212.[ch] is used for userspace
> and kernelspace, and I don't want to have two versions.

But in this case, these functions don't have to be EXPORT_SYMBOL'ed?

And besides this, they are global functions meaning that although they 
are never used inside the kernel, they need space for every user of 
FireWire.

What about wrapping them inside #ifndef __KERNEL__ ?

cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




