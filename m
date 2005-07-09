From: Ben Collins <bcollins@debian.org>
Subject: Sync with Linus, getting back to fluid development
Message-ID: <20050710000704.GB2972@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 17:08:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Just sent a patch to Linus to sync our tree with his. You will notice that
I reverted the MODE10 conversion changes so that things work again.

Getting back into a smooth patch flow is my main goal right now. Instead
of me going back through the list to find outstanding patches, if anyone
has any patches, resend them now. If there are any outstanding issues that
have not been resolved, bring them up now.

In the mean time, I will be attempting to setup a git tree so that Andrew
can pull our changes more easily into the development cycle of the kernel
(I will still sync manually with the mainline, but being in Andrew's tree
gives us some testing we wouldn't normally see).

No, the git tree will not be public. It's not going to be anything special
other than a mirror (hopefully an automated one) of our current tree, with
periodic merging with the mainline kernel.

Maybe sometime down the line, we may end up switching to git, but I don't
see that happening anytime soon. Git just isn't ready for the average user
yet.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



