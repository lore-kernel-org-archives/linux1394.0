Message-ID: <48E0F96E.8070004@s5r6.in-berlin.de>
Date: Mon, 29 Sep 2008 17:51:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Patch] fix two resource allocation bugs in fw-cdev.c
References: <20080926203545.GD3935@redhat.com> <48DD6809.408@s5r6.in-berlin.de>
	<20080929151908.GG3935@redhat.com>
In-Reply-To: <20080929151908.GG3935@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Sat, Sep 27, 2008 at 12:54:01AM +0200, Stefan Richter wrote:
>> Jay Fenlason wrote:
>> >Bug #1: the resource_handle used to number resources will eventually
>> >wrap, potentially resulting in two resources having the same handle.
...
>> >This will lead to a system crash when the wrong resource is freed.
>> > 
>> > I don't think so.  But if it would, the crashing code needed to be fixed 
>> > too.
> 
> It crashes.  To see the crash,
...
> make the handle wrap after only 256 iterations.

Nice, one more bug to work on.  I wasn't really afraid to run out of 
them anytime soon though.

...
>> and the BUG_ON is unnecessary.)
...
> Of course the BUG_ON should be unneeded.  All BUG_ONs should be
> unneeded.  They're all just paranoia.  Once in a great while they're
> worthwhile paranoia.

BUG_ON makes most sense if there is nested code involved, for example 
code with an API in between.  This BUG_ON here guards only a few lines 
of code which we are hopefully capable to keep bugfree throughout time.
-- 
Stefan Richter
-=====-==--- =--= ===-=
http://arcgraph.de/sr/



