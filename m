From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] arm_set/get_buf()
Message-ID: <20031014121027.GN552@phunnypharm.org>
References: <12437.1065597332@www67.gmx.net> <15599.1066123284@www28.gmx.net>
Mime-Version: 1.0
In-Reply-To: <15599.1066123284@www28.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 14 05:20:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Oct 14, 2003 at 11:21:24AM +0200, Alexander Neundorf wrote:
> > Hi,   
> >    
> > there was consensus on this list that the raw1394_arm_get_buf() and 
> > raw1394_arm_set_buf()  should be  included into libraw1394. Originally the
>  
> > patches came from Alexander Unrau.  
> >  
> > raw1394_arm_set_buf() enables you to set the contents of an arm-mapped 
> > memory area. This is the only  way to fill this memory with data from  
> > userspace. raw1394_arm_get_buf() returns the contents.   
> > I use raw1394_arm_set_buf() since several months and for me it works 
> > absolutely without any problems.   
> >    
> > I removed the arm_mmap_buf() and arm_unmmap_buf() calls from the patch, 
> > since I personally don't need them and here on the list there were also
> some 
> > issues raised with these functions.   
>  
> Ok, so there were no objections... 
> So I guess this means it is ok to commit the patch to both (2.4 and 2.6) 
> branches... 

No, nothing goes into 2.4 unless it breaks some very fundemental issues.
Consider 2.4 dead except to the most crucial patches.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



