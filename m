Subject: Re: Why are firewire writes significantly slower?
Mime-Version: 1.0 (Apple Message framework v553)
From: Ken Offer <koffer@arlut.utexas.edu>
In-Reply-To: <d98ca0c4119c69293f8b48d04e21135d@key.net>
Message-Id: <24162E3C-7ED3-11D9-9F0A-000393467F1A@arlut.utexas.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 14 13:56:37 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

The test program was very simple.  It was compiled using GCC and ran on 
both OS X and Linux.

The writes are done with "write".  The buffer was one megabyte in 
length.  When a file got to be close to 2GB in length, the next file 
was opened.

Nothing fancy.

And in answer to another question here, yes the FireATA FWB2AA35D 
(simple name, huh?) is a Firewire 800 drive.

On Thursday, February 10, 2005, at 05:18  PM, Travis Griggs wrote:

>
> On Feb 8, 2005, at 13:09, Ken Offer wrote:
>
>> Hi all,
>>
>> Why doesn't Linux perform near the same speed on firewire writes as 
>> MacOS X 10.3?  I've noticed Linux is way slower.  I mean 
>> significantly slower.  One might even say embarrassingly so.
>>
>> Machine:       PowerPC G4 Xserve
>> Drive:         FireATA FWB2AA35D
>>
>> Data Rate      OS
>> ==============================
>> 48.38 MB/s     MacOS X 10.3
>> 29.60 MB/s     Yellow Dog 3.01 with the kernel 2.4.25-ben1 (SMP).
>>
>> Same machine and drive for both tests.  Granted the file system is 
>> different (HFS+ vs. XFS), but I would expect the XFS file system to 
>> be faster than HFS+.
>>
>> Are the linux drivers simply less efficient?
>>
>> P.S. - before someone says "install a 2.6" kernel, I've tried.  
>> Yellow Dog 4.0 REFUSES to install on a G4 Xserve (the installer 
>> croaks with "No init found").  I've tried installing a 2.6 kernel 
>> under Yellow Dog 3.01 and I got an illegal memory access in Open 
>> Firmware.  So... no joy with the 2.6 kernel.
>>
>
> What kind of "writes" are these? Am I to infer that this is targeted 
> at a firewire drive or something? My first thought was isochronous 
> "writes" or transmission. For which the theoretical maximum is 32MB/s 
> at the 400 speed. I have been able to saturate this before. And then I 
> thought, maybe the OSX drivers can do the 800 speed but the Linux ones 
> can't (what is the answer on this actually?).
>
> --
> Travis Griggs
> Objologist
> "Conference calls: the appearance of doing work without the substance 
> thereof" -- Bruce Boyer
>
>
> -----------------------------------------
> DISCLAIMER: This email is bound by the terms and conditions described 
> at
> http://www.key.net/disclaimer.htm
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




