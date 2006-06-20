Date: Tue, 20 Jun 2006 05:22:51 +0100
From: Al Viro <viro@ftp.linux.org.uk>
Subject: Re: [git pull] ieee1394 tree for 2.6.18
Message-ID: <20060620042250.GP27946@ftp.linux.org.uk>
References: <44954102.3090901@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0606191902350.5498@g5.osdl.org>
	<20060620025552.GO27946@ftp.linux.org.uk>
	<Pine.LNX.4.64.0606192007460.5498@g5.osdl.org>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.64.0606192007460.5498@g5.osdl.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@osdl.org>
Cc: Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@ubuntu.com>, linux-kernel@vger.kernel.org, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, Jun 19, 2006 at 08:14:45PM -0700, Linus Torvalds wrote:
> But that's not the point.
> 
> I want to know what I'm pulling _ahead_ of time, AND I WANT TO KNOW THAT 
> WHAT I PULL IS WHAT THE SENDER INTENDED ME TO PULL!

No arguments; that's a different question.

I'm _not_ saying that you should <something>.

I'm saying that often _I_ am curious about the log _in_ _some_ _remote_ _tree_.
Preferably - without fetch + git log + rm .git/refs/tmp + git prune, which
is how I do that now.  git prune is quite slow, for one thing...

It's not about kernel or getting stuff merged; the question is about git
and cheaper way to do the thing I often find useful.  IOW, read that as
"BTW, is there a way to get such information out of git without too much
PITA?"



