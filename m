Message-ID: <4967B0E7.6090309@s5r6.in-berlin.de>
Date: Fri, 09 Jan 2009 21:17:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>	
	<1231404355.18613.68.camel@localhost.localdomain>	
	<4965D58E.1050606@s5r6.in-berlin.de>
	<1231531501.3434.9.camel@localhost.localdomain>
In-Reply-To: <1231531501.3434.9.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> Bad news:  I'm still getting this same crash on 2.6.28 (from the test
> branch) as well as the latest Fedora kernel 2.6.27.9-159.fc10.  Both are
> x86_64 SMP.
> 
> It only happens when I allocate an iso resource with the ioctl and then
> let it be freed automatically upon device close.  Then, the second,
> third, or fourth time running that code, there is a crash upon closing
> the device.  The crash never happens on the first run.  For this reason,
> I suspect some type of memory corruption.
> 
> My current theory is there is a refcounting bug in the new code that
> does client refcounting, causing memory corruption upon device close
> with deferred free of the client.  I haven't found it yet though.
> 
> I will send some code to reproduce the crash shortly.

OK.  Yesterday I tested with a simple client which
  - allocated an iso resource,
  - waited to read the corresponding event,
  - did a broadcast transaction,
  - waited for the corresponding event,
  - slept until ^C.

I guess...

>> Unless I'm missing something in this call trace, the NULL dereference
>> was either r->release or r->release(), or...?  The latter shouldn't
>> happen since I always set r->release before putting something into the
>> idr, and the latter shouldn't happen if lib/idr.c works correctly...
>>
> 
> I added some code to check the above case, and no, that is not the
> problem.
> 
> It seems that idr_for_each() is calling shutdown_resource() for a handle
> that doesn't even exist.  For example, if my iso resource is given
> handle 2, idr_for_each() calls the callback for handles 1 and 2, even
> though handle 1 never existed.

...I should simply add a read transaction to a remote node before the
iso resource ioctl to get your crash.

Because if there was already a handle 1 of which your client knew
nothing, then that's probably because of a transaction which went into
the idr.
-- 
Stefan Richter
-=====-==--= ---= -=--=
http://arcgraph.de/sr/



