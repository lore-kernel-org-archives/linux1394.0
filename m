Message-ID: <46E6ECAA.30601@s5r6.in-berlin.de>
Date: Tue, 11 Sep 2007 21:29:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: regression: fireware causes oops during system
References: <20070911190043.GA1577@elf.ucw.cz>
	<1189537716.7620.192.camel@cunning>
In-Reply-To: <1189537716.7620.192.camel@cunning>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net, kernel list <linux-kernel@vger.kernel.org>, Pavel Machek <pavel@ucw.cz>

Ben Collins wrote:
> On Tue, 2007-09-11 at 21:00 +0200, Pavel Machek wrote:
>> I noticed empty suspend stopped working around 2.6.23-rc4, and it is
>> still present in 2.6.23-rc6. To reproduce
>> 
>> swapoff -a 
>> echo disk > /sys/power/state
>> echo disk > /sys/power/state
>> 
>> Unsetting
>> 
>> CONFIG_IEEE1394=y
>> 
>> solves the problem.
> 
> Since this is easy to reproduce, can you bisect it down?

I will check in a minute what I pushed out after 2.6.23-rc1, may save
Pavel some time.
-- 
Stefan Richter
-=====-=-=== =--= -=-==
http://arcgraph.de/sr/



