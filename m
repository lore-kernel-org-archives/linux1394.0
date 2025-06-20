Date: Fri, 20 Jun 2025 19:29:48 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: Possible regression with the FW643 chipset
Message-ID: <aFUxFOKsMpURMCGj@marvin.atrad.com.au>
References: <aFSbwoRkxkISumSk@marvin.atrad.com.au>
 <42E4440A-11E8-4BD5-B27F-6FB0CBEFC1C8@paranoici.org>
MIME-Version: 1.0
In-Reply-To: <42E4440A-11E8-4BD5-B27F-6FB0CBEFC1C8@paranoici.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: AreYouLoco? <areyouloco@paranoici.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Jun 20, 2025 at 09:32:57AM +0000, AreYouLoco? wrote:
> Good you reported it even before I did.

Thanks for adding your input.

> I am willing to build kernels and test patches.

Oh ok, that's awesome!  Would you be willing to do what's called a "git
bisect" to discover the kernel that faulted?  In simplified terms the
process is this:

 1. Identify a kernel that works (6.6 in our case) and one that doesn't
    (6.12 for the present situation).  Call one that works version W and the
    one that doesn't F.

 2. Choose a kernel half way between W and F.  Build and test.

 3. If the new kernel works, set W to that kernel version.
    If the new kernel fails, set F to that kernel version.

 4. Go to step 2 until the earliest failing version is found.

In practice the "versions" used here are git commits but the principle
remains the same.  The git revision control system also greatly simplifies
this by automating the management of the versions.  Steps 2-4 come down
to answering a "did it work" question and recompiling/testing a new kernel.

If you do a web search on "linux kernel git bisect" you'll find many
tutorials which walk you through the process.

It would be *really* appreciated if you could give this a go as it should
identify the precise kernel commit that caused the problem.  I'm happy to
assist off-list if required.

Regards
  jonathan



