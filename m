From: Ben Collins <bcollins@debian.org>
Subject: Re: about IPon1394
Message-ID: <20050711005457.GM14956@phunnypharm.org>
References: <3D0ECF47-9C85-4906-9173-A82E37F7F76F@mac.com> <200506300913.j5U9Du5Y009777@netlx050.vf.utwente.nl>
Mime-Version: 1.0
In-Reply-To: <200506300913.j5U9Du5Y009777@netlx050.vf.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 17:56:59 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: 'Niels' <noggin@mac.com>, 'Steve Kinneberg' <kberg@pobox.com>, linux1394-devel@lists.sourceforge.net

On Thu, Jun 30, 2005 at 11:13:54AM +0200, Zhang Yuchen wrote:
> > I think the real question would be why are you trying to do this?  
> > What is your application/problem to be solved?
> > 
> > .niels
> > 
> 
> In my case, I need to port a network protocol to IPover1394, which uses the
> source MAC address in header and already works on real Ethernet. 

Is this an IP protocol? Doesn't sound like it, since what you are talking
about can't work with routing (locally switched protocol?).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



