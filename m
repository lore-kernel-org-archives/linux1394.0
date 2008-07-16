Message-ID: <487E4194.10600@s5r6.in-berlin.de>
Date: Wed, 16 Jul 2008 20:44:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Packet-per-buffer support
References: <1216186903.5831.18.camel@pisces.mit.edu>	<1216232293.26078.3.camel@dmoore.corp.google.com>
	<20080716182728.10467.qmail@stuge.se>
In-Reply-To: <20080716182728.10467.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> On Wed, Jul 16, 2008 at 11:18:13AM -0700, David Moore wrote:
>>> ioctl()
>> Oops, this is a read() not an ioctl(), but my reasoning still
>> applies.
> 
> Mine too.

I'm only guessing, but I too think that process context is preferable. 
Then the involved CPU load is subject to the normal scheduling which the 
user can influence, more or less.
-- 
Stefan Richter
-=====-==--- -=== =----
http://arcgraph.de/sr/



