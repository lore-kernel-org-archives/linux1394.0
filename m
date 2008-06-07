Message-ID: <484A395E.7010004@s5r6.in-berlin.de>
Date: Sat, 07 Jun 2008 09:31:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2.1: add support for ISO
	resource	management
References: <200806061245.21292.jwilson@redhat.com>
	<200806062128.14498.jwilson@redhat.com>
In-Reply-To: <200806062128.14498.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Pete Zaitcev <zaitcev@redhat.com>

Jarod Wilson wrote:
> On Friday 06 June 2008 12:45:21 pm Jarod Wilson wrote:
>> +               a->lock_data[1] = cpu_to_be32(be32_to_cpu(lout) & ~1);
> 
> I forgot! I especially wanted to point out this line. Its super-neato. :)
> 
> Take lout, flip it to cpu-ending and & it with 0, then flip it to big-ending 
> and store it in lock_data[1]... Why not just 'a->lock_data[1] = 0;'? :)

No, the line results in
	a->lock_data[1] = lout & cpu_to_be32(0xfffffffe);
You saw a ~-1. :-)
-- 
Stefan Richter
-=====-==--- -==- --===
http://arcgraph.de/sr/



