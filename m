From: Ben Collins <bcollins@debian.org>
Subject: Re: SVN Auth access will be over SSH
Message-ID: <20021226022237.GA16077@hopper.phunnypharm.org>
References: <20021217035918.GE504@hopper.phunnypharm.org> <20021217143539.A389@morpheus> <20021217195949.GQ504@hopper.phunnypharm.org> <20021217152654.A1240@morpheus> <20021217203216.GR504@hopper.phunnypharm.org> <20021220022839.A5687@morpheus> <20021220075241.GP504@hopper.phunnypharm.org> <20021223042048.A11763@morpheus> <20021223145633.GQ504@hopper.phunnypharm.org> <20021225193505.A17154@morpheus>
Mime-Version: 1.0
In-Reply-To: <20021225193505.A17154@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 25 18:24:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 25, 2002 at 07:35:05PM -0500, Dan Maas wrote:
> Hi Ben - Very sorry for bothering you in the middle of the
> holiday... I have been trying to commit a patch to the SVN repository
> but now when I connect it asks for "dmaas@svn.linux1394.org's
> password" (which doesn't make sense, since it should be using my
> public/private key pair, and my keys don't have passphrases). As far
> as I know my SSH configuration has not changed at all.

I can't see anything wrong with the current setup. My ssh key auth still
works. Can you give me a debug out from ssh on your end?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



