From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for hanging ohci driver
Message-ID: <20021116045033.GB522@phunnypharm.org>
References: <3DD4FAD8.1030508@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DD4FAD8.1030508@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 20:52:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Fri, Nov 15, 2002 at 02:47:04PM +0100, Manfred Weihs wrote:
> I was able to track down some of the hangs I experienced on my machine 
> (thanks to Linux Kernel Crash Dumps).


Thanks for tracking this down! I redid the self-id interrupt handling in
r667 based on your patch and comments. Can you try that rev and see if
you can force (or not force) the old behavior you experienced?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



