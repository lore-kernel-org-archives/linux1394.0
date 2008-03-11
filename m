Date: Mon, 10 Mar 2008 21:18:27 -0600
From: Matthew Wilcox <matthew@wil.cx>
Subject: Re: linux-next: semaphore tree merge conflicts
Message-ID: <20080311031827.GA21482@parisc-linux.org>
References: <20080311140231.e69c631b.sfr@canb.auug.org.au>
MIME-Version: 1.0
In-Reply-To: <20080311140231.e69c631b.sfr@canb.auug.org.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: linux-next@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On Tue, Mar 11, 2008 at 02:02:31PM +1100, Stephen Rothwell wrote:
> Hi Willy,
> 
> The semaphore tree today conflicts with drivers/firewire/fw-device.c
> where the ieee1394 next tree has removed an include of linux/rwsem.h and
> added linux/string.h.  I can cope with this one for now.
> 
> (I actually left linux/rwsem.h in today by accident)

Unless they're deleting this line:

static DECLARE_RWSEM(idr_rwsem);

that would be a bug on their part.

Since I don't touch the rwsem include, it looks like this is purely a
textual conflict.

I'm wondering about leaving out the asm/semaphore.h -> linux/semaphore.h
patch for the -next tree.  Leaving the transition to be more gradual
would certainly make your life easier.

-- 
Intel are signing my paycheques ... these opinions are still mine
"Bill, look, we understand that you're interested in selling us this
operating system, but compare it to ours.  We can't possibly take such
a retrograde step."



