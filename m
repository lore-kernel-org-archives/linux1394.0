Message-ID: <48CB9720.50802@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 12:34:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC patch 3/3] ieee1394: raw1394: make write() thread-safe
References: <tkrat.0df9cff587ba5fed@s5r6.in-berlin.de>
	<tkrat.39c930f50f011685@s5r6.in-berlin.de>
	<tkrat.96c860da86743cd5@s5r6.in-berlin.de>
In-Reply-To: <tkrat.96c860da86743cd5@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2008-08-16:
> Application programs should use a libraw1394 handle only in a single
> thread.  The raw1394 driver was apparently relying on this, because it
> did nothing to protect its fi->state variable from corruption due to
> concurrent accesses.
> 
> We now serialize the fi->state accesses.  This affects the write() path.
> We re-use the state_mutex which was introduced to protect fi->iso_state
> accesses in the ioctl() path.  These paths and accesses are independent
> of each other, hence separate mutexes could be used.  But I don't see
> much benefit in that.

Since there was no (negative) comment, I now committed this and the 
other two raw1394 patches "replace BKL by local mutex, make ioctl() and 
mmap() thread-safe" and "narrow down the state_mutex protected region" 
to linux1394-2.6.git, as candidates for 2.6.28(-rc1).

Also queued up:  The unrelated nodemgr patch "survive a few seconds 
connection loss" from 2008-08-19.
-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/



