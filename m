Message-ID: <3E077DAB.1000902@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Ok to break 2.4.x compat in trunk
References: <20021223192928.GA28606@hopper.phunnypharm.org>
In-Reply-To: <20021223192928.GA28606@hopper.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 13:20:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> I'm declaring it ok to break 2.4.x compatibility in trunk now.

I am not really happy about this, because I still use Linux 2.4. And I 
think probably many other developers do so as well.

> I want to start moving to some 2.5.x specific things like entire device
> layer. Most of this will be a real pain to support compatibility with
> 2.4.x and will also add complexity that can only breed bugs.

I understand, that we have to bring in bleeding edge 2.5 stuff. But as 
long as 2.4 is the latest stable version, it would be nice to have the 
latest 1394 driver working with this as well.

> Since we have a 2.4.x branch, we'll stick with that, and diverge trunk
> to be 2.5.x only.

But the problem with the 2.4 branch is, that it is rather old and many 
of the new features of trunk are not included. If I understood 
correctly, that is the branch, that goes to the official Linux 2.4 
kernel source, and we should only commit bugfixes, but no new features 
there.
So I would like to have all our new features, as long as they are 
compatible with 2.4.

I see two possibilites:
1) Separate branches. Either develop 2.5 only stuff in a separate 
branch, that gets merged to trunk, when 2.5 gets stable (i.e. 2.6 or 
3.0), or develop 2.5 stuff in trunk and create a kind of 
linux-2.4-bleeding-edge branch. In both cases developers should commit 
patches (as long as they are compatible with both kernels, and I think 
most patches work with both kernels) to trunk and the branch.
2) Try to keep compatibility (with macros, ifdefs etc.). That was the 
way Andreas Bombe maintained the driver. The code in the repository 
always was compatible with (at least) one stable kernel line. Of course 
the drawback is more complex code.

Manfred




