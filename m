From: Ben Collins <bcollins@debian.org>
Subject: Re: Can't enable PCILynx in kernel config
Message-ID: <20021103014539.GH1521@phunnypharm.org>
References: <3DC47A9D.2080105@goingware.com>
Mime-Version: 1.0
In-Reply-To: <3DC47A9D.2080105@goingware.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  2 17:50:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Nov 02, 2002 at 08:23:41PM -0500, Michael D. Crawford wrote:
> I just got the debian version of the linux kernel 2.4.19 sources, I think 
> it is debian's 2.4.19-4.  I also applied the debian powerpc kernel patch.  
> I'm using a Mac 8500 with a G4 CPU upgrade card from PowerLogix.
> 
> When I configure the kernel, the option to select the PCILynx driver is 
> disabled.  If I use "make xconfig", the option is there but is dimmed and 
> there are no buttons for it.  If I use "make menu config" I can go to the 
> option but selecting it doesn't do anything.

YOu need I2C bitbang support.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



