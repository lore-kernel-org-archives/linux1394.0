From: Ben Collins <bcollins@debian.org>
Subject: Re: What is nodemg?
Message-ID: <20041019162206.GE19186@phunnypharm.org>
References: <200410190946.i9J9kSX22492@netlx050.vf.utwente.nl>
Mime-Version: 1.0
In-Reply-To: <200410190946.i9J9kSX22492@netlx050.vf.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 19 10:35:30 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Oct 19, 2004 at 11:46:20AM +0200, Zhang Yuchen wrote:
> Hi, 
> 
> What is nodemgr functionality in 1394 subsystem? Why we should enable it or
> disable it during compiling?

For anything useful, you should enable it. The nodemgr handles probing the
bus for nodes after a bus reset, checking for recognized functionality
(via the driver model and hotplug API's), notifying drives like sbp2 and
dv1394 about bus resets for nodes they are using, and handling disconnects
of nodes as it pertains to these protocol drivers.

Leaving out nodemgr should only be done if you are doing strictly raw
access to the bus and nodes (e.g. via raw1394).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



