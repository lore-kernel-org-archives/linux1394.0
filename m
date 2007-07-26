Message-ID: <46A7EBC3.60305@s5r6.in-berlin.de>
Date: Thu, 26 Jul 2007 02:33:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: dvgrab doesn't work on Debian since Linux 2.6.22
References: <200707252320.36169.schanzi_@gmx.de>
	<200707251455.29457.dan@dennedy.org>
In-Reply-To: <200707251455.29457.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Schanze <eriks@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, 432614@bugs.debian.org, Dan Dennedy <dan@dennedy.org>, linux1394-user@lists.sourceforge.net, 432614-forwarded@bugs.debian.org

> On Wednesday 25 July 2007 2:20:35 pm Erik Schanze wrote:
>> Running dvgrab on kernel 2.6.21 works with this warning in syslog:
>> " kernel: raw1394: WARNING - Program "dvgrab" uses unsupported
>>      isochronous request types which will be removed in a next kernel
>>      release
>>   kernel: raw1394: Update your software to use libraw1394's newer
>>      interface"
> 
> Well, then that's a really old version of dvgrab.

Note:  These unsupported functions have been removed in kernel 2.6.23-rc1.

If there are very good reasons to bring them back (I wouldn't know of
any), please speak up so that I can send a reverting patch to Linus in time.
-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/



