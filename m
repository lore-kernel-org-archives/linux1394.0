Subject: Re: [PATCH 4/4] firewire: add a Firewire/IEEE 1394 driver-api chapter
References: <bc5e5ede-6f22-476d-f6f2-e65e57d995b6@infradead.org>
 <5b583ae0-87bc-4443-563d-55a84a7e6d5b@infradead.org>
 <20180117211942.0d353c2b@kant>
 <a08e0f89-154e-373e-259d-652e0a9c726e@infradead.org>
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Message-ID: <8cd46a6b-5655-11ba-b0d7-8bafb8d7299a@sakamocchi.jp>
Date: Thu, 18 Jan 2018 07:29:19 +0900
MIME-Version: 1.0
In-Reply-To: <a08e0f89-154e-373e-259d-652e0a9c726e@infradead.org>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Randy Dunlap <rdunlap@infradead.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

Hi,

On Jan 18 2018 05:35, Randy Dunlap wrote:
> On 01/17/2018 12:19 PM, Stefan Richter wrote:
>> On Jan 15 Randy Dunlap wrote:
>>> Do I need to resend these 4 patches?
>>> or did you want someone else to merge them?
>>
>> You don't need to resend; I'm merely being ultra slow...
> 
> :)
> 
>> I only read your patches so far and they are OK.  But I still want to read
>> your few additional documentations in the context of the source, and I
>> want to make a quick build test.  Never in my life did I build kernel
>> documentation, hence need to get up to speed WRT tool chain.  Do you have
>> a pointer to something akin to a mini how to?  Haven't found any yet.
> 
> You need to have Sphinx version 1.3 or later installed.  Newer would be better,
> like 1.4.9.
> Also the sphinx_rtd_theme.
> (These are listed in Documentation/doc-guide/sphinx.rst along with other info.)
> 
> I only build html output, like so:
> 
> $ mkdir -p DOC1
> $ /usr/bin/time make -j4 O=DOC1 htmldocs 2>&1 | tee doc1.out

I can review your patchset. I'm an author of a committed document in the 
other subsystem ('sound/designs/tracepoints.rst')[1].

I have one nitpicking. One of your patch includes TBD in its 
'introduction and overview chapter'[2], while it's better to complete 
documentation when committing to upstream. Do you have a plan to fill it 
near future? Or you'd like someone to do it alternatively?


[1] 
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/sound/designs/tracepoints.rst
[2] 
https://sourceforge.net/p/linux1394/mailman/linux1394-devel/thread/bc5e5ede-6f22-476d-f6f2-e65e57d995b6%40infradead.org/#msg36170367


Regards

Takashi Sakamoto

