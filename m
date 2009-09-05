Subject: Re: Ooops with 2.6.31-rc7
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.c508979b9af656c0@s5r6.in-berlin.de>
References: <4AA119A5.9000105@cam.ac.uk>
	<tkrat.c6382d44c1c0be7c@s5r6.in-berlin.de> <4AA144D1.7030109@cam.ac.uk>
	<tkrat.c508979b9af656c0@s5r6.in-berlin.de>
Date: Fri, 04 Sep 2009 19:09:11 -0700
Message-Id: <1252116551.3383.26.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2009-09-04 at 21:18 +0200, Stefan Richter wrote:
> Jonathan Cameron wrote:
> > Machine is working fine with 2.6.30.5 and as it is in a live
> > experiment (which had a rather large gap this afternoon - oops)
> 
> OK, so let's take a look at the post 2.6.30 updates to firewire.
> 
> Instead of my ohci_cancel_packet suggestion, please try revert commit
> 6fdc03709433ccc2005f0f593ae9d9dd04f7b485 "firewire: core: do not DMA-map
> stack addresses".  I.e. reverse-apply
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff_plain;h=6fdc03709433ccc2005f0f593ae9d9dd04f7b485
> on top of 2.6.31-rc* when you get a chance to crash a test box again.
> 

Stefan, I have an idea what the problem is.  In this code:

void foo(__be32 a[2]) {
    __be32 b[2];
}

I don't think it's true that sizeof(a) == sizeof(b).  By coincidence,
it's true on x86-64, but not on x86-32.  This affects the patch in
several places.

-David




