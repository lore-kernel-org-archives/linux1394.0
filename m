From: Ben Collins <bcollins@debian.org>
Subject: Re: registering large address-ranges failes
Message-ID: <20040316130406.GO7711@phunnypharm.org>
References: <200403161253.10320.alois.flamme@gmx.de>
Mime-Version: 1.0
In-Reply-To: <200403161253.10320.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 05:26:32 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, Mar 16, 2004 at 12:53:10PM +0100, Alois Flammensboeck wrote:
> Hi,
> Is there any known bug in libraw1394 rev139 together with ieee1394 
> Kernel-Module with arm-patch for kernel 2.4 that registering of 
> address-ranges larger than 128 kB will fail immediatly. I have this problem 
> and I don't know how to solve. I don't know exactly, but I think that some 
> times ago I had the same combination running without these errors. At the 
> moment I can exclude that any wrong parameter will be sent to 
> raw1394_arm_register (I'm programming in ObjectPascal(Kylix)) because I've 
> checked this. With Kernel 2.6 on another machine it is also no problem. But 
> on my workstation here with kernel 2.4.22 it will be one.

Trace that call in the raw1394 driver to see where it is failing.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



