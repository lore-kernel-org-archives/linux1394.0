From: Ben Collins <bcollins@debian.org>
Subject: Re: Kernel debug output caused by 1394 modules while using Kino + Kernel 2.6.5 (sleeping function called...)
Message-ID: <20040420040329.GG3647@phunnypharm.org>
References: <407A2EAF.1080508@cisco.com> <407B0A6D.3050304@cisco.com> <20040412212227.GY1947@phunnypharm.org> <1082429509.1673.72.camel@gaston> <20040420030140.GF3647@phunnypharm.org> <1082432014.1689.74.camel@gaston>
Mime-Version: 1.0
In-Reply-To: <1082432014.1689.74.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 19 21:33:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: Richard Kinder <rkinder@cisco.com>, linux1394-devel@lists.sourceforge.net

> > I looked at it once. It's going to take some real rework to get it
> > right.
> 
> Isn't it possible to just queue pool disposal to a workqeueu or such ?

Pool disposal? This is the iso layer in ohci1394 pulling a spinlock.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



