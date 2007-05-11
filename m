Date: Fri, 11 May 2007 23:31:35 +0200 (MEST)
From: Jan Engelhardt <jengelh@localhost>
Subject: Re: [patch 3/3] Use menuconfig objects II - IEEE1394
In-Reply-To: <4644CC20.5080001@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.61.0705112329500.9570@yvahk01.tjqt.qr>
References: <200705110543.l4B5hclt007510@shell0.pdx.osdl.net>
	<4644CC20.5080001@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net


On May 11 2007 22:03, Stefan Richter wrote:
>akpm@linux-foundation.org wrote:
>> 
>> diff -puN drivers/ieee1394/Kconfig~use-menuconfig-objects-ii-ieee1394 drivers/ieee1394/Kconfig
>> --- a/drivers/ieee1394/Kconfig~use-menuconfig-objects-ii-ieee1394
>> +++ a/drivers/ieee1394/Kconfig
>> @@ -1,5 +1,9 @@
>> -menu "IEEE 1394 (FireWire) support"
>> +menuconfig IEEE1394_SUPPORT
>> +	bool "IEEE 1394 (FireWire) support"
>>  	depends on PCI || BROKEN
>> +	default y
>> +
>> +if IEEE1394_SUPPORT

I generally don't mind how you turn and flip it, I just wanted that the
whole thing can go disappear by the power of one keystroke. I even
followed your suggestion to add a IEEE1394_SUPPORT to disable both
stacks at once :o
Change it as you like.


	Jan
-- 



