Message-ID: <452593AC.3000406@s5r6.in-berlin.de>
Date: Fri, 06 Oct 2006 01:22:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394 regression in 2.6.19-rc1
References: <Pine.LNX.4.64.0610042017340.3952@g5.osdl.org>
	<200610052132.11544.s0348365@sms.ed.ac.uk>
	<4525842F.3040109@s5r6.in-berlin.de>
	<200610052337.17805.s0348365@sms.ed.ac.uk>
In-Reply-To: <200610052337.17805.s0348365@sms.ed.ac.uk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alistair John Strachan <s0348365@sms.ed.ac.uk>
Cc: Linus Torvalds <torvalds@osdl.org>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

Alistair John Strachan wrote:
> On Thursday 05 October 2006 23:16, Stefan Richter wrote:
>> ...you can then revert the 'switch to kthread' patch and see if the
>> message "Running dma failed because Node ID is not valid" disappears.
>> Would be nice if you could test that.
> 
> Of course. I tried reverting these two, and it has not helped.

Thanks.

> -rw-r--r--  1 root root 562133 2006-10-05 23:29 kernel/drivers/ieee1394/ieee1394.ko
> 
> (KBUILD only regenerated this file, I hope that's correct.)

Yes.

> http://devzero.co.uk/~alistair/ieee1394/dmesg-2.6.19-rc1-reverts.gz

One more thing you could to try if you can spare the time:

Build and boot Linux _2.6.18_ after applying this patchkit:
http://me.in-berlin.de/~s5r6/linux1394/updates/
This is only little more of 1394 stuff than what is now in 2.6.19-rc1.

This test would at least give a hint if changes sent via the linux1394
git tree are the culprit, or some change from outside.

In case you are familiar with quilt, take the quilt variant of the
patchkit instead of the collapsed patch. Short instructions on the
patchkits are on the website. The quilt patchset would allow to hunt
down the bad patch by bisection --- if the bad one is among the 1394
updates in the first place.
-- 
Stefan Richter
-=====-=-==- =-=- --==-
http://arcgraph.de/sr/



