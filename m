Message-ID: <4426D981.3060601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] video1394: be quiet
References: <43FEE4C1.8020909@gentoo.org> <44061835.2010600@s5r6.in-berlin.de> <20060326011025.GI9682@conscoop.ottawa.on.ca>
In-Reply-To: <20060326011025.GI9682@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 26 10:13:17 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Daniel Drake <dsd@gentoo.org>, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Wed, Mar 01, 2006 at 10:55:01PM +0100, Stefan Richter wrote:
>> [...] while supporting sbp2 users I am sometimes needing more verbose
>> debug logs from them [...] It'd be nice in such situations if log
>> verbosity could be raised via module load  parameter or sysfs.
> 
> Yeah.  I got about halfway through a patch to do that a while ago, but
> then ran out of time and forgot about it.  It's still on my (extensive)
> list of things to do.

On the other hand, I am becoming more optimistic that "excessive" debug 
output becomes less relevant with each new Linux release as far as sbp2 
is concerned. :-) And users need to compile anyway when we ask them to 
test existing bug fixes.

What about Daniel's video1394 patch though?
-- 
Stefan Richter
-=====-=-==- --== ==-=-
http://arcgraph.de/sr/



