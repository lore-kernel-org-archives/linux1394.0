Message-ID: <3DD8D480.1060901@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Fix for hanging ohci driver
References: <3DD4FAD8.1030508@ict.tuwien.ac.at> <20021116045033.GB522@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 03:54:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> Thanks for tracking this down! I redid the self-id interrupt handling in
> r667 based on your patch and comments. Can you try that rev and see if
> you can force (or not force) the old behavior you experienced?

OK. I just did a few tests using the latest svn version, and it works 
fine. I was able to generate bus reset storms, but did not experience 
any freeze. So that problem seems to be fixed.

BTW: I saw, that you created a linux-2.4 branch in svn. So I think, that 
you intend, that trunk will no more be included in future releases of 
Linux-2.4. But in my opinion this fix should be included in Linux-2.4, 
because it fixes a stability problem.

Manfred




