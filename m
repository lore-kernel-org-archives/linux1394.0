From: Ben Collins <bcollins@debian.org>
Subject: Re: Interrupt sharing causing I/O errors when writing to Firewire IDE disks?
Message-ID: <20031021201018.GG518@phunnypharm.org>
References: <20031021143833.GD518@phunnypharm.org> <Pine.LNX.4.44.0310211437440.1978-100000@fapestniegd>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0310211437440.1978-100000@fapestniegd>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 21 19:37:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James S. White" <james@jameswhite.org>
Cc: "Michael C. B. Ashley" <mcba@phys.unsw.edu.au>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Tue, Oct 21, 2003 at 02:39:06PM -0500, James S. White wrote:
> Is this new code in the 2.6 trunk as well?
> I have been seeing this for a while but I'm still on 2.6.0-test3.

Then how about trying trunk. The problem I am talking about doesn't even
apply to our latest 2.6.0 code, but it probably did to 2.6.0-test3. Not
only that, but before 2.6.0-test7 my system would slow to a halt aswell,
nothing to do with sbp2 though.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



