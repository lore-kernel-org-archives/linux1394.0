From: Ben Collins <bcollins@debian.org>
Subject: Re: Ok to break 2.4.x compat in trunk
Message-ID: <20021223214141.GB28606@hopper.phunnypharm.org>
References: <20021223192928.GA28606@hopper.phunnypharm.org> <3E077DAB.1000902@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3E077DAB.1000902@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 13:43:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Dec 23, 2002 at 10:18:35PM +0100, Manfred Weihs wrote:
> Ben Collins wrote:
> >I'm declaring it ok to break 2.4.x compatibility in trunk now.
> 
> I am not really happy about this, because I still use Linux 2.4. And I 
> think probably many other developers do so as well.

I only use 2.4.x. I can't run 2.5 on any of my ultrasparcs yet.

The main thing is, the compatibility code is a huge overhead, and
forcing ourselves to maintain it means bugs and limiting the latest code
to a subset of the features available to us.

I've always been a strong believer in moving foward when it is
appropriate. I think it is time we started getting our head revision
ready for the next stable kernel release.

Having two branches is bad enough right now. It's overhead for us to
have to backport fixes. Having three trees will pretty much kill things
altogether.

Also, when I say bug fixes only in the linux-2.4 branch, things like
fixing the ISO mechanisms to work better is a bug fix to me. Tlabel
pools would be a nice backport. These are fixes (larger than normal, but
still fixes). Just anything that large should get sent to the list for
comments first.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



