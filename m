From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] brand new raw1394_arm_set/get_buf()
Message-ID: <20031107012117.GU7904@phunnypharm.org>
References: <7762.1067949635@www20.gmx.net> <3FAABFEB.5070704@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3FAABFEB.5070704@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  6 17:48:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Nov 06, 2003 at 10:40:59PM +0100, Manfred Weihs wrote:
> Alexander Neundorf wrote:
> >It has been reworked by Manfred Weihs, the famous author of the original  
> >arm-support in the linux firewire drivers !  
> 
> :-)
> 
> >I use this code since several months without problems, so it would be nice
> >if  
> >somebody could apply the patches (probably except the one for the 2.4  
> >branch).  
> 
> OK. If nobody complains, I will commit the driver part to trunk next 
> weekend.
> 
> The libraw patch should then of course also be commited. But I have only 
> write access to the driver repository, not to libraw1394.
> Therefore: Ben, could you either extend my commit right to libraw1394 or 
> commit the libraw1394 patch once the driver part is commited.

Your commit has been extended to include libraw1394.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



