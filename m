From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>
	<004801c84ed4$6dbec030$493c4090$@com>
	<477E4F2F.4020804@s5r6.in-berlin.de>
In-Reply-To: <477E4F2F.4020804@s5r6.in-berlin.de>
Subject: RE: How to implement ieee1394_bus_type
Date: Fri, 4 Jan 2008 22:39:00 +0100
Message-ID: <009601c84f1a$386b9de0$a942d9a0$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hello,

I'm using Ubuntu 7.10, kernel 2.6.22-14.

After loading the driver, it is visible in /sys/bus/ieee1394/drivers/
But there are no instances in /sys/bus/ieee1394/devices/ (at least, none
that seem to be instances of my driver)
I guess there's something wrong with the id_table, I'll check with the
manufacturer of the device if those id's are correct.


> Note, the ieee1394 driver has two module parameters which would prevent
> the ROM scanning or the automatic driver attachment if you switch these
> parameters to values other the default values:
>   - disable_nodemgr: leave this 0, otherwise the nodemgr wouldn't run),
>   - ignore_drivers: leave this 0, otherwise the .match() method would
>     skip newly added unit directory devices).

I didn't mess with the ieee1394-driver, so I guess these parameters are
correct? (is there any way to check this?)

Thank you for your help so far, it's really helping me forward.


Greetings,
Ben




