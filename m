Date: Sat, 28 Apr 2007 09:47:16 +0200 (MEST)
From: Jan Engelhardt <jengelh@localhost>
Subject: Re: [PATCH 13/30] Use menuconfig objects - IEEE1394
In-Reply-To: <4632638D.2050004@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.61.0704280944100.506@yvahk01.tjqt.qr>
References: <Pine.LNX.4.61.0704102046520.32056@yvahk01.tjqt.qr>
	<Pine.LNX.4.61.0704102316160.32056@yvahk01.tjqt.qr>
	<4632638D.2050004@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>


On Apr 27 2007 22:56, Stefan Richter wrote:

>> -config IEEE1394
>> +menuconfig IEEE1394
>>  	tristate "IEEE 1394 (FireWire) support"
>>  	depends on PCI || BROKEN
>>  	select NET
>[...]
>
>Unless there are objections, I will merge it into my queue of IEEE 1394
>updates for Linus.

Yes, I do have objections now that the ieee1394 is different in
2.6.21-rc7-mm1.
Now you have two options in the firewire menu, namely the new
stack and the old stack. Then menuconfig is not really suitable
anymore.
So please skip it until the old stack finds its way out (which may
take some more time, yes).


Jan
-- 



