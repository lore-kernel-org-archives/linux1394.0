From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-ID: <20030518045840.A8450@morpheus>
References: <20030517220248.4c40f965.billfink@mindspring.com> <20030517225549.A5710@morpheus> <20030518002432.1b397d70.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030518002432.1b397d70.billfink@mindspring.com>; from billfink@mindspring.com on Sun, May 18, 2003 at 12:24:32AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 01:59:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Bill. One more suggestion before we take more drastic measures:
can you double-check that you have the correct device major and minor
numbers? 

ls /dev/ieee1394/dv/host0/NTSC/in

and check that the device numbers are 171, 32.

If that looks OK, would you mind doing a binary search in our SVN
repository to find exactly which revision broke the code?
i.e. download the rev half-way between known-good and known-bad
points, see if it works, and keep cutting down until you locate two
successive revs where one works and one doesn't. (if you'd like more
detailed instructions, let me know).

I don't know what else to recommend since I can't reproduce the
problem (I just verified that DV recording works with the latest 2.4
branch on my x86). We had some endianness issues a long time ago, but
I thought we solved them all... Another possible culprit is the new
PCI DMA code, whose behavior is very platform-specific, and hasn't
been tested everywhere yet. (though both PPC and UltraSPARC were
believed to work). If you could binary search for the offending rev,
that would tell us a whole lot more about how to solve the problem.

Thanks,
Dan



