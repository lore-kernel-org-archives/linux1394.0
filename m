From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030518125224.259143d3.billfink@mindspring.com>
In-Reply-To: <20030518045840.A8450@morpheus>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<20030517225549.A5710@morpheus>
	<20030518002432.1b397d70.billfink@mindspring.com>
	<20030518045840.A8450@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 09:53:10 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,

On Sun, 18 May 2003, Dan Maas wrote:

> Thanks Bill. One more suggestion before we take more drastic measures:
> can you double-check that you have the correct device major and minor
> numbers? 
> 
> ls /dev/ieee1394/dv/host0/NTSC/in
> 
> and check that the device numbers are 171, 32.

Yes, they're correct.

> If that looks OK, would you mind doing a binary search in our SVN
> repository to find exactly which revision broke the code?
> i.e. download the rev half-way between known-good and known-bad
> points, see if it works, and keep cutting down until you locate two
> successive revs where one works and one doesn't. (if you'd like more
> detailed instructions, let me know).

So I guess I'll need an svn client for that.  It would help if
you could tell me the svn commands I would need to check out specific
versions or dates of the ieee1394 code.  The only version I could
find for the working code is that it has ohci1394 rev 578.

> I don't know what else to recommend since I can't reproduce the
> problem (I just verified that DV recording works with the latest 2.4
> branch on my x86). We had some endianness issues a long time ago, but
> I thought we solved them all... Another possible culprit is the new
> PCI DMA code, whose behavior is very platform-specific, and hasn't
> been tested everywhere yet. (though both PPC and UltraSPARC were
> believed to work). If you could binary search for the offending rev,
> that would tell us a whole lot more about how to solve the problem.

I'll work on that.  As I mentioned, dvgrab still works for me with
the new code, so it must use a different mechanism.  It's only directly
reading /dev/ieee1394/dv/host0/NTSC/in (such as with cat or xine) that
fails.

						-Thanks

						-Bill



