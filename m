From: Ben Collins <bcollins@debian.org>
Subject: Re: SVN number downstream
Message-ID: <20040430030052.GL3647@phunnypharm.org>
References: <40916A1F.3090103@key.net>
Mime-Version: 1.0
In-Reply-To: <40916A1F.3090103@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 29 20:11:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

On Thu, Apr 29, 2004 at 01:48:31PM -0700, Travis Griggs wrote:
> Is there anyway to put the SVN version number of a given release back 
> into the source code? Here's my frustration. Debian's libraw1394-5. I 
> have no idea what svn version that came from. I know what svn version 
> I've loaded and built for my own development purposes, but if I go to 
> start releasing software to a bunch of systems based on Debian, then I 
> just have no way of even guessing where that thing comes from. The same 
> is true for the drivers. I get and build kernels from kernel.org. I know 
>  the 1394 driver is tracking *better* now with 2.6, but I don't know 
> how close.

Check http://www.linux1394.org/viewcvs/libraw1394/tags/

Find the version you have, and go to it. It will show you the revision
for each release.

As far as linux1394 tracking "better" in 2.6, it's been tracking almost
syncronously for almost a year now.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



