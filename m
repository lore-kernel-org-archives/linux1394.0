From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 SVN vs Linus differences
Message-ID: <20050922211313.GA25773@swissdisk.com>
References: <20050922213815.GY1114@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050922213815.GY1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 15:20:41 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On Thu, Sep 22, 2005 at 05:38:15PM -0400, Jody McIntyre wrote:
> There are many differences between sbp2.[ch] in SVN and Linus's tree.
> I posted two of the obvious ones here (and will check them into SVN when
> it comes back up) but there are many others.

I wouldn't check anything into SVN at the moment. I plan on stopping
development in that tree and switching to git.

Let's keep Linus' tree as the primary right now. Just merge all of our
outstanding things there.

BTW, Linux1394.org should be back up. Might have to wait for dns to
propogate.

> Stefan, can you look into the situation?  It appears not all of the
> changes in your 03 patch are in SVN, but there are other changes as
> well.  I will check through the history of Linus's tree when I get the
> chance.
> 
> Jody
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by:
> Tame your development challenges with Apache's Geronimo App Server. Download
> it for free - -and be entered to win a 42" plasma tv or your very own
> Sony(tm)PSP.  Click here to play: http://sourceforge.net/geronimo.php
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



