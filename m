From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: svn wedged?
Message-ID: <20050305180732.GG1111@conscoop.ottawa.on.ca>
References: <200503032245.j23MjHlW032279@einhorn.in-berlin.de> <20050304162344.GA28236@internal>
Mime-Version: 1.0
In-Reply-To: <20050304162344.GA28236@internal>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  5 10:08:38 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Mar 04, 2005 at 11:23:45AM -0500, Ben Collins wrote:
> I surely hope it is not diverging from the main repository. I don't want
> our users to have to use bk to get the latest patches.

It diverges only when SVN is down.  Right now, there's one patch in SVN
that's not yet in BK, and there are two patches in BK that are not yet
in SVN.  SVN has been down every time I've tried it for over a week, but
I'll certainly sync it with BK when it comes back.

Another place where the latest patches (but no revision history) can be
found is in the -mm kernel series:
http://kernel.org/pub/linux/kernel/people/akpm/patches/2.6/

Look in the broken-out directory for bk-ieee1394.patch .

Jody



