Message-ID: <45268FB1.6080605@s5r6.in-berlin.de>
Date: Fri, 06 Oct 2006 19:17:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394 regression in 2.6.19-rc1
References: <Pine.LNX.4.64.0610042017340.3952@g5.osdl.org>
	<200610052132.11544.s0348365@sms.ed.ac.uk>
	<4525842F.3040109@s5r6.in-berlin.de>
	<200610052337.17805.s0348365@sms.ed.ac.uk>
	<452593AC.3000406@s5r6.in-berlin.de>
	<45266042.4060107@s5r6.in-berlin.de>
In-Reply-To: <45266042.4060107@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alistair John Strachan <s0348365@sms.ed.ac.uk>
Cc: Linus Torvalds <torvalds@osdl.org>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

I wrote:
> I saw the messages and the delay that you described now too, using Linux
> 2.6.18 + all IEEE 1394 updates. I will continue to narrow the cause down.

It's as I suspected:
"ieee1394: nodemgr: switch to kthread api, replace reset semaphore"
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff_plain;h=d2f119fe319528da8c76a1107459d6f478cbf28c

Before that, I get a selfID-complete event, then nodemgr starts its
work. After that its the reverse, which lets nodemgr inject a packet
before the bus is completely ready. (So it's actually a regression in
ieee1394 core's high-level functions, not in ohci1394. And it's harmless.)

I will post when I have a fix.
-- 
Stefan Richter
-=====-=-==- =-=- --==-
http://arcgraph.de/sr/



