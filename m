From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.4.21/962 build problem
Message-ID: <20030618223207.GX542@hopper.phunnypharm.org>
References: <200306181620.37985.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
In-Reply-To: <200306181620.37985.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 16:41:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Christian <Daniel.A.Christian@NASA.gov>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Jun 18, 2003 at 04:20:37PM -0700, Dan Christian wrote:
> I'm having some trouble building 2.4.21 using the nightly tarball 
> (revision 962).
> 
> First of all the tarball seems to be missing Config.in.  So I used the 
> one from 2.4.21.  That lets "make oldconfig" work.

You need branches/linux-2.4, not trunk.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



