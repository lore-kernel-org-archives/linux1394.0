Message-ID: <4730EE5D.6050708@s5r6.in-berlin.de>
Date: Tue, 06 Nov 2007 23:44:45 +0100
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
	<472397BC.3030308@s5r6.in-berlin.de>
	<tkrat.3f9b26b28897e271@s5r6.in-berlin.de>
In-Reply-To: <tkrat.3f9b26b28897e271@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote:
>>> when I turn the Icecube off some time
>>> after that, the Scsi_Host, scsi_device and the sd block device don't
>>> vanish.  Firewire-sbp2 does not log any of the usual messages from when
>>> devices are plugged out or switched off.  The fw_device and fw_unit are
>>> destroyed though, according to what is shown in sysfs.
...
> Also happened twice today on my main PC which I don't suspend and resume
> while I tested the login and reconnect behavior with multiple devices
> together on the same bus.
> 
> There is properly a concurrency issue between the rearming workqueue
> jobs and sbp2_update, regarding reference counting (getting us one more
> reference than desired under unlucky circumstances).

Sequence of events with a disk which will later be properly removed
(happens to be a bus-powered 2.5" disk):

	"phy config: ... gap_count=5"
	sbp2_login()
	"logged in to..."
	sbp2_update()
	"sbp2_scsi_abort"
	"scsi: Device offlined..."
	"orb reply timed out..."
	sbp2_login()
	"logged in to..."

Sequence of events with a disk which will later not be properly removed
(IceCube+):

	sbp2_login()
	"phy config: ... gap_count=5"
	sbp2_update()
	"orb reply timed out"
	sbp2_login()
	"logged in to...."

I.e. the bug happens if sbp2_update is called while sbp2_login is
waiting for login status.  This condition may happen since my patch
"fw-sbp2: use an own workqueue (fix system responsiveness)" which I
submitted for 2.6.24-rc1.  I'm going to try a potential fix now.
-- 
Stefan Richter
-=====-=-=== =-== ---=-
http://arcgraph.de/sr/



