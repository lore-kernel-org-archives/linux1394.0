From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for hanging ohci driver
Message-ID: <20021118123307.GH544@phunnypharm.org>
References: <3DD4FAD8.1030508@ict.tuwien.ac.at> <20021116045033.GB522@phunnypharm.org> <3DD8D480.1060901@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DD8D480.1060901@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 04:35:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Mon, Nov 18, 2002 at 12:52:32PM +0100, Manfred Weihs wrote:
> Ben Collins wrote:
> >Thanks for tracking this down! I redid the self-id interrupt handling in
> >r667 based on your patch and comments. Can you try that rev and see if
> >you can force (or not force) the old behavior you experienced?
> 
> OK. I just did a few tests using the latest svn version, and it works 
> fine. I was able to generate bus reset storms, but did not experience 
> any freeze. So that problem seems to be fixed.

Thanks for testing.

> BTW: I saw, that you created a linux-2.4 branch in svn. So I think, that 
> you intend, that trunk will no more be included in future releases of 
> Linux-2.4. But in my opinion this fix should be included in Linux-2.4, 
> because it fixes a stability problem.

Very true.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



