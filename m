Subject: Re: Why are firewire writes significantly slower?
Mime-Version: 1.0 (Apple Message framework v553)
From: Ken Offer <koffer@arlut.utexas.edu>
In-Reply-To: <200502150729.j1F7TekW020600@einhorn.in-berlin.de>
Message-Id: <4E1B8105-7F8B-11D9-B20C-000393467F1A@arlut.utexas.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 11:55:24 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I did try.  I got the 1394commander to compile, but unfortunately it 
wouldn't link against libraw properly.  I think it wanted the "so.8" 
version of libraw, and there was only a "so.5" version.  I think the 
libraw I was using was version 1.5, but I'm not sure.  When I created a 
symbolic link to fix the link problem, 1394commander couldn't write 
because some write call was not exported.  Sorry for being nebulous 
about the details, but the machine I tried to compile on is currently 
unavailable, and I got busy on other stuff.

On Tuesday, February 15, 2005, at 01:30  AM, Stefan Richter wrote:

> Ken Offer wrote:
>> The test program was very simple.  It was compiled using GCC and ran 
>> on
>> both OS X and Linux.
>>
>> The writes are done with "write".  The buffer was one megabyte in
>> length.  When a file got to be close to 2GB in length, the next file
>> was opened.
>
> As I mentioned, the partitions to write to should be at the same
> cylinders or at least very close to each other.
>
>> Nothing fancy.
>>
>> And in answer to another question here, yes the FireATA FWB2AA35D
>> (simple name, huh?) is a Firewire 800 drive.
>
> I did not find it by web search, that is why I asked. I tried only one
> search engine though.
>
> Since host and disk are both 1394b compliant it is reasonable to assume
> that both are 1394b Beta mode capable. But could you please run the
> simple 1394commander test I mentioned? If hdparm shows nearly the same
> values before and after the 1394commander trick, then the bus is in the
> optimal Beta arbitration mode instead of old-fashioned 1394a
> arbitration.
>
>>> On Feb 8, 2005, at 13:09, Ken Offer wrote:
>>>> 48.38 MB/s     MacOS X 10.3
>>>> 29.60 MB/s     Yellow Dog 3.01 with the kernel 2.4.25-ben1 (SMP).
>
> I am not sure if the sbp2 driver of this kernel was already defaulted 
> to
> serialized I/O. Try both, serialized and de-serialized (which is
> supposed to be performance friendlier). Also try bigger 
> sbp2_max_sectors
> values. And double check that sbp2 actually shows S800 as maximum 
> speed.
> Both parameters could help the SBP-2 bridge's firmware to optimize
> transfers.
> -- 
> Stefan Richter
> -=====-=-=-= --=- -====
> http://arcgraph.de/sr/

+--------------------------------------------------------------+
| Ken Offer                               Office: 512-835-3859 |
| Email: koffer@arlut.utexas.edu             Fax: 512-835-3259 |
| Applied Research Laboratories, University of Texas at Austin |
+--------------------------------------------------------------+




