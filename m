From: Ben Collins <bcollins@debian.org>
Subject: Re: exclusive_login
Message-ID: <20030924165027.GG718@phunnypharm.org>
References: <5.2.1.1.0.20030924151218.033c52c0@box.ing.unibs.it>
Mime-Version: 1.0
In-Reply-To: <5.2.1.1.0.20030924151218.033c52c0@box.ing.unibs.it>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 10:17:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francesco Gringoli <francesco.gringoli@box.ing.unibs.it>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Sep 24, 2003 at 03:23:49PM +0200, Francesco Gringoli wrote:
> Hi all,
> 
> has anybody done some experiments with the sbp2 module
> trying to attach the same external hd box to more than one host?
> 
> I'm currently using a nec chipset controller and a dvico external hd box.
> Everything is ok when I try a single host setup.
> But when I connect the hd box to both hosts, setting
> "sbp2_exclusive_login=0", I get errors
> about the inability of the dvico to support not exclusive login.
> 
> Has anyone succeeded? If yes, which combination
> of ieee1394 controller/hd external box?

The SBP2 device needs to support multiple logins. You would need to get
a different SBP2 device.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



