Message-ID: <4568D265.10208@s5r6.in-berlin.de>
Date: Sun, 26 Nov 2006 00:31:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 login timeout + BUG in nodemgr/ sysfs_create_file (was Re:
	Spinup of SCSI Disks: allow_restart won't work on 2.6.18)
References: <455DF39A.6090209@fbihome.de> <455E2D44.5030903@gmx.de>
	<455E4703.3080005@s5r6.in-berlin.de> <456188FD.3020108@fbihome.de>
	<45619611.5020502@s5r6.in-berlin.de> <45622CF5.507@fbihome.de>
	<45624009.3040208@s5r6.in-berlin.de>
	<456392C6.901@s5r6.in-berlin.de> <4568C3A5.70002@fbihome.de>
In-Reply-To: <4568C3A5.70002@fbihome.de>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joern Quillman <quillman@fbihome.de>
Cc: linux1394-devel@lists.sourceforge.net

Joern Quillman wrote:
> Stefan Richter wrote:
...
>> try to reproduce this
>>  - under Linux 2.6.18,
>>  - under Linux 2.6.19-rcX plus ieee1394 updates from
>>    http://me.in-berlin.de/~s5r6/linux1394/updates/.
...
> I installed your patch and did the following test:
> Booting up, login in and then turning on the external enclosure with the
> three bridges and disks.
> After detecting /dev/sda it got stuck for about 15 seconds and then
> continued to detect the remaining two disks sdb and sdc
> But!!
> I also bootet up 2.6.17 Debian Kernel and it had the same behaviour.

Does the 15 seconds pause occur exactly before the "login timed-out"
message or somewhere else?

> 2.6.19-rc6 without your patch still throws a BUG message.
> The 3 different logs are attached in the order
> 2.6.17-Debian
> 2.6.19-rc6 without patch
> 2.6.19-rc6 with your latest patch

The fact that 2.6.19-rc6 + patch does not show the BUG could /perhaps/
be explained by
http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.19-rc6/patches/172-ieee1394-nodemgr-revise-semaphore-protection-of-driver-core-data.patch

But this does not explain why 2.6.17 does not show the BUG either.

> Hope this helps

Yes, it does.

> I will try to reproduce/test it under 2.6.18 at this weekend, too.
[...]

Thanks,
-- 
Stefan Richter
-=====-=-==- =-== ==-=-
http://arcgraph.de/sr/



