Date: Fri, 12 Sep 2008 18:50:05 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fix ioctl() return code
In-Reply-To: <tkrat.493afb74a83d8130@s5r6.in-berlin.de>
Message-ID: <tkrat.60e418f76c2301e7@s5r6.in-berlin.de>
References: <tkrat.c72b18329e529788@s5r6.in-berlin.de>
	<tkrat.e45a7e204a9613e5@s5r6.in-berlin.de>
	<tkrat.b90869c975033ad1@s5r6.in-berlin.de>
	<tkrat.493afb74a83d8130@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> I wrote:
>> Reported by Jay Fenlason:  ioctl() did not return as intended
>>   - the data size sent by ioctl_send_request,
> 
> It's actually the size of data read from userspace into the kernel, not
> the size of data sent over the wire, and thus a rather meaningless
> number.

...and these were my words, not his; only those were his:

>>   - the number of datagrams enqueued by ioctl_queue_iso.

and I seem to need a vacation.
-- 
Stefan Richter
-=====-==--- =--= -==--
http://arcgraph.de/sr/




