From: Ben Collins <bcollins@debian.org>
Subject: Re: svn wedged?
Message-ID: <20050305023009.GA29804@internal>
References: <200503042320.j24NKiiF003392@einhorn.in-berlin.de> <20050304232908.GB7673@starks.org>
Mime-Version: 1.0
In-Reply-To: <20050304232908.GB7673@starks.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  4 20:40:36 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Stark <stark1394@starks.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Mar 04, 2005 at 03:29:08PM -0800, Jonathan Stark wrote:
> Quoting Stefan Richter (stefanr@s5r6.in-berlin.de):
> > > Join subversion devel and find out why it keeps getting wedged :)
> > 
> > I expected something more trivial, somehow... ;-)
> 
> Sorry; my joining of linux1394-devel was one message too late to
> get Ben's direct email and respond to him offlist ...
> 
> Are you using BDB or FSFS?  I've seen BDB lock up and cause issues 
> in the past.  If you're already using FSFS, then perhaps someone does 
> need to go look at the subversion-devel list :)

I switched to fsfs today, so we'll see how that goes. I also installed
websvn at the below URL, to test that in place of viewcvs aswell.

http://www.linux1394.org/websvn/

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



