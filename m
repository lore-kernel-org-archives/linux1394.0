From: Ben Collins <bcollins@debian.org>
Subject: Re: being up to date
Message-ID: <20040110203609.GG31486@phunnypharm.org>
References: <3FFF2FC3.9020508@key.net>
Mime-Version: 1.0
In-Reply-To: <3FFF2FC3.9020508@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 13:31:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

On Fri, Jan 09, 2004 at 02:48:35PM -0800, Travis Griggs wrote:
> I've been lurking in the list for a while, and used to be more active. 
> We've been building a system around linux 1394 stuff. It's been working 
> pretty well. But we've been having some problems with root node issues. 
> I've been kind of waiting to tackle the problem until 2.6.0 had come 
> out. I had begun to get the impression that the 2.6.0 branch was where 
> the attention was at. So... now I've got 2.6.0 compiled and running 
> (right now in fact). The question is then, how do I make sure I've got 
> the latest good versions of the driver _and_ of libraw? Is it the same 
> routine as before. Go get 'em from the web repository, patch the 2.6.0 
> sources, recompile. Same for libraw? How far behind the stable edge is 
> 2.6.0 for example?

2.6.0 was a little behind, only because Linus held back any major
changes. Starting at 2.6.1, the kernel will stay in pretty close sync
with our trunk.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



