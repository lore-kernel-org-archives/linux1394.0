Subject: Re: Why are firewire writes significantly slower?
Mime-Version: 1.0 (Apple Message framework v553)
From: Ken Offer <koffer@arlut.utexas.edu>
In-Reply-To: <200502150828.j1F8SokW024635@einhorn.in-berlin.de>
Message-Id: <62ED50D4-7F8E-11D9-B20C-000393467F1A@arlut.utexas.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 12:17:16 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

Hi Stefan,

I have no idea how close or far the cylinders were during these tests.  
I assume both the HFS+ and XFS file systems would put blocks of the 
same file close together.  This wasn't a test where I was trying to get 
fancy by seeking around in a file.  Think simple.  Really simple.  In 
fact, it was like this:

1.  Allocate 1MB buffer.
2.  Create a file (name derived from an incrementing counter in 
user-passed directory.)
3.  Poll keyboard for quit.
4.  Write the buffer to the file.
5.  Is file almost 2GB in size?  No?  Go to step 3.
6.  Close file.
7.  Go to step 2.

Yes, the HFS+ filesystem had journaling turned on, and it was created 
by Apple's disk utility.

The XFS file system was created with something like "mkfs -t xfs 
/dev/hdc2".  I'm pretty sure XFS always journals.

I don't know if the buffer I was writing was zeroed out or not.  It 
contained whatever malloc returned.  I doubt malloc zeros buffers.

On Tuesday, February 15, 2005, at 02:29  AM, Stefan Richter wrote:

> I wrote:
>> Ken Offer wrote:
>>> The writes are done with "write".  The buffer was one megabyte in
>>> length.  When a file got to be close to 2GB in length, the next file
>>> was opened.
>>
>> As I mentioned, the partitions to write to should be at the same
>> cylinders or at least very close to each other.
>
> PS: If they were not located at the exact same place, they should not
> only be near to each other but they should also be small. If they were
> located at the same cylinders, they should be small, too, or your test
> should have used most of the size of the partition. The test should of
> course be run more than once since the system is complex enough to show
> stochastic behaviour.
>
> If you wrote only zeros, we need to know whether the filesystems have
> special support for sparse files. Better write a mixture of 1s and 0s.
> (According to a document at developer.apple.com, HFS+ does not support
> sparse files though. UFS under OS X and XFS under Irix support sparse
> files. I do not know whether XFS under Linux actually supports sparse
> files and whether a simple write() uses this support.)
>
> As I mentioned, test with activated journal on both filesystems to be
> fair. Should probably be a metadata-only journal on both, but better
> check this too.
>
>> But could you please run the
>> simple 1394commander test I mentioned? If hdparm shows nearly the same
>> values before and after the 1394commander trick, then the bus is in 
>> the
>> optimal Beta arbitration mode
>
> "hdparm -tT" should always be repeated as well. (Run it at least twice
> before the command and twice after it; more than twice if the two 
> values
> differ significantly.)
>
> Just thought I should mention it. :-)
> -- 
> Stefan Richter
> -=====-=-=-= --=- -====
> http://arcgraph.de/sr/
>
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real 
> users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>
+--------------------------------------------------------------+
| Ken Offer                               Office: 512-835-3859 |
| Email: koffer@arlut.utexas.edu             Fax: 512-835-3259 |
| Applied Research Laboratories, University of Texas at Austin |
+--------------------------------------------------------------+




