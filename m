Message-Id: <200502150828.j1F8SokW024635@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: Why are firewire writes significantly slower?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 00:29:49 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Ken Offer wrote:
>> The writes are done with "write".  The buffer was one megabyte in 
>> length.  When a file got to be close to 2GB in length, the next file 
>> was opened.
> 
> As I mentioned, the partitions to write to should be at the same
> cylinders or at least very close to each other.

PS: If they were not located at the exact same place, they should not
only be near to each other but they should also be small. If they were
located at the same cylinders, they should be small, too, or your test
should have used most of the size of the partition. The test should of
course be run more than once since the system is complex enough to show
stochastic behaviour.

If you wrote only zeros, we need to know whether the filesystems have
special support for sparse files. Better write a mixture of 1s and 0s.
(According to a document at developer.apple.com, HFS+ does not support
sparse files though. UFS under OS X and XFS under Irix support sparse
files. I do not know whether XFS under Linux actually supports sparse
files and whether a simple write() uses this support.)

As I mentioned, test with activated journal on both filesystems to be
fair. Should probably be a metadata-only journal on both, but better
check this too.

> But could you please run the
> simple 1394commander test I mentioned? If hdparm shows nearly the same
> values before and after the 1394commander trick, then the bus is in the
> optimal Beta arbitration mode

"hdparm -tT" should always be repeated as well. (Run it at least twice
before the command and twice after it; more than twice if the two values
differ significantly.)

Just thought I should mention it. :-)
-- 
Stefan Richter
-=====-=-=-= --=- -====
http://arcgraph.de/sr/




