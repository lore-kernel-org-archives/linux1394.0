From: Ben Collins <bcollins@debian.org>
Subject: Re: Interrupt sharing causing I/O errors when writing to Firewire IDE disks?
Message-ID: <20031021143833.GD518@phunnypharm.org>
References: <20031021141448.W70594@newt.phys.unsw.edu.au>
Mime-Version: 1.0
In-Reply-To: <20031021141448.W70594@newt.phys.unsw.edu.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 21 11:56:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael C. B. Ashley" <mcba@phys.unsw.edu.au>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Tue, Oct 21, 2003 at 02:29:36PM +1000, Michael C. B. Ashley wrote:
> Hi folks,
> 
> Along with many other people on these lists, I have experienced problems
> with writing to Firewire disks. The typical symptoms are that the computer
> slows right down, and the kernel log fills up with device I/O errors. The
> disk then becomes inaccessible.  Reloading the ieee1394 modules can lead
> to a kernel oops.

Please test the latest code I just committed to the linux-2.4 branch as
of last night. I am pretty sure it will fix your problem.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



