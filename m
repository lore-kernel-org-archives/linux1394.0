From: Ben Collins <bcollins@debian.org>
Subject: Re: 1394 on 32 bit architectures
Message-ID: <20021022122400.GO536@phunnypharm.org>
References: <Pine.LNX.4.44.0210221156520.2021-100000@jeckle.adv>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0210221156520.2021-100000@jeckle.adv>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 05:25:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Oct 22, 2002 at 12:01:00PM +0100, Matthew Spencer wrote:
> 
> Just a quick question,
> Do the 1394 drivers work on architectures without 64 bit registers?  I 
> have noticed liberal usage of u64 types throughout the code so does this 
> mean that there will be large changes required to get the drivers working 
> on 32 bit architectures?
> 
> For your information, I am attempting to get them working on an arm 
> architecture (with full PCI/DMA capabilities) with little luck at present.

Currently I know that the stack works on i386 (32bit), PowerPC(32bit)
and UltraSPARC (64bit).

64bit data types do not imply a 64bit processor. 32bit machines can
handle 64bit datatypes just fine, because the compiler handles the logic
behind the math.

Let me know how your arm work goes. The fact is, our drivers are pretty
portable (with the exception of video1394, because it uses virt_to_bus).
Not only between 32bit/64bit, but also between big-endian and
little-endian (I do 90% of my testing on UltraSPARC).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



