Date: Thu, 1 Nov 2007 02:58:50 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
In-Reply-To: <472397BC.3030308@s5r6.in-berlin.de>
Message-ID: <tkrat.3f9b26b28897e271@s5r6.in-berlin.de>
References: <11810860252987-git-send-email-krh@redhat.com> 
	<466AD80C.6060802@s5r6.in-berlin.de>
	<59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
	<466B1DE8.3010904@s5r6.in-berlin.de>
	<466C3BA6.9040602@s5r6.in-berlin.de>
	<46AB2C93.1090804@s5r6.in-berlin.de>
	<47235AD4.7030705@s5r6.in-berlin.de>
	<472397BC.3030308@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

On 27 Oct, Stefan Richter wrote:
>> when I turn the Icecube off some time
>> after that, the Scsi_Host, scsi_device and the sd block device don't
>> vanish.  Firewire-sbp2 does not log any of the usual messages from when
>> devices are plugged out or switched off.  The fw_device and fw_unit are
>> destroyed though, according to what is shown in sysfs.
...
> The unplug bug as seen on the mini doesn't happen on the APM notebook
> with the Icecube for some reason, but it did happen with the Icecube+.

Also happened twice today on my main PC which I don't suspend and resume
while I tested the login and reconnect behavior with multiple devices
together on the same bus.

There is properly a concurrency issue between the rearming workqueue
jobs and sbp2_update, regarding reference counting (getting us one more
reference than desired under unlucky circumstances).
-- 
Stefan Richter
-=====-=-=== =-== ----=
http://arcgraph.de/sr/




