From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.3-bk6 - ieee1394 working again
Message-ID: <20040224220715.GN468@phunnypharm.org>
References: <1077660126.5514.2.camel@linuxbox.home.bluffs.ab.ca>
Mime-Version: 1.0
In-Reply-To: <1077660126.5514.2.camel@linuxbox.home.bluffs.ab.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 14:37:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dale K Dicks <dale_d@telusplanet.net>
Cc: IEEE 1394 <linux1394-devel@lists.sourceforge.net>

On Tue, Feb 24, 2004 at 03:02:06PM -0700, Dale K Dicks wrote:
> i installed -bk6 today and my iPod is working again.  thanks!

Cool!

> only one error - and i think it is from "hotplug"
> 
> appears on tty0 when you connect the iPod and load the modules:
> 
> cat:
> //sys/devices/pci0000:00/0000:00:ie.0/0000:02:0a.2/fw-host0/00a2700020a6aa0/00a2700020abaa0-0/host6/g:0:0:0/type : no such file or directory

Yeah, I am getting messages from /sbin/hotplug (ieee1394.agent) aswell.
Not sure why.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



