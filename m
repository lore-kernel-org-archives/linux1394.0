From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2, physical dma
Message-ID: <20040317160114.GV2255@phunnypharm.org>
References: <40586520.8010700@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <40586520.8010700@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 09:17:47 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

> On trunk (i.e. Linux 2.6) we could -- since we can perform per host 
> address range mapping -- only register the address range for those 
> hosts, which do not support physical dmn. For that purpose we would have 
> to add a function or a flag to the hpsb_host struct to tell, whether 
> physical dma is enabled. I think, that the current implementation will 
> not work cleanly, if I connect two sbp-2 devices (unfortunately I cannot 
> test this, because I only have one sbp2 drive), because it seems that 
> sbp2_alloc_device will try to map the address range a second time for 
> the second device, which will not work (although this should not be a 
> problem, because the address range is already registered for this driver).

sbp2_alloc_device() only registers the address space the first time the
hostinfo is created (which only happens once per host).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



