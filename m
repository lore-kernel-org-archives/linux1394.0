From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 release coming
Message-ID: <20030714133254.GJ450@phunnypharm.org>
References: <10944.1058164317@www48.gmx.net>
Mime-Version: 1.0
In-Reply-To: <10944.1058164317@www48.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 14 06:33:30 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Jul 14, 2003 at 08:31:57AM +0200, a.neundorf-work@gmx.net wrote:
> Hi Ben,  
>  
> > Any last requests? I've been wanting to get the new ioctl/rawiso stuff  
> > out for awhile. The soversion is being bumped to 6.0.1.  
>   
> Any specific date ?  
> Dan (and I) is currently working on improving some rawiso issues, maybe
> there should be some time to  
> test the new code thoroughly.  
> Additionally I'd like to have the attached patch comitted, which uses
> vamlloc() instead of kmalloc() for  
> allocationg memory blocks > 128K for arm memory areas, it stores which one
> was used in with_vmalloc. 
> I use this code here since several weeks without noticing any problems. 
>   
> The patch is against the 2.4 branch.  

Sure, but let's get rid of stuff like:


+                if (addr->with_vmalloc)
+                   vfree(addr->addr_space_buffer);
+                else
                 kfree(addr->addr_space_buffer);

I believe in reducing the size of diffs as much as anyone, but not at
the cost of crappy formatting.

Also, please attempt to create a patch against 2.5 aswell.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



