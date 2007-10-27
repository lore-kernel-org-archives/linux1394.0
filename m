Message-ID: <472397BC.3030308@s5r6.in-berlin.de>
Date: Sat, 27 Oct 2007 21:55:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
References: <11810860252987-git-send-email-krh@redhat.com>	
	<466AD80C.6060802@s5r6.in-berlin.de>
	<59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
	<466B1DE8.3010904@s5r6.in-berlin.de>
	<466C3BA6.9040602@s5r6.in-berlin.de>
	<46AB2C93.1090804@s5r6.in-berlin.de>
	<47235AD4.7030705@s5r6.in-berlin.de>
In-Reply-To: <47235AD4.7030705@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote:
>>>>>> With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
>>>>>> OXUF 922 bridge), the kernel will lock up
>>>>>>   - right after resume if fw-sbp2 was loaded before suspend
>>>>>>   - or immediately when fw-sbp2 is modprobed after resume.
>> (This is with APM suspend-to-RAM.)
...
> Retested on a different machine:  Mac mini, 2.6.23 + all current
> firewire patches, x86-64 SMP, suspend to RAM.
...
> when I turn the Icecube off some time
> after that, the Scsi_Host, scsi_device and the sd block device don't
> vanish.  Firewire-sbp2 does not log any of the usual messages from when
> devices are plugged out or switched off.  The fw_device and fw_unit are
> destroyed though, according to what is shown in sysfs.

I checked the old APM notebook again, now with 2.6.23 + all current
firewire patches.  The panic is gone.  I love it when unwatched bugs fix
themselves.

The unplug bug as seen on the mini doesn't happen on the APM notebook
with the Icecube for some reason, but it did happen with the Icecube+.
-- 
Stefan Richter
-=====-=-=== =-=- ==-==
http://arcgraph.de/sr/



