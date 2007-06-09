Message-ID: <466B1DE8.3010904@s5r6.in-berlin.de>
Date: Sat, 09 Jun 2007 23:38:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
References: <11810860252987-git-send-email-krh@redhat.com>	
	<466AD80C.6060802@s5r6.in-berlin.de>
	<59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
In-Reply-To: <59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 6/9/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> I also can suspend and resume with a 1394a SBP-2 disk connected during
>> suspend (Momobay FX-3A with TI StorageLynx bridge), and the disk is
>> accessible after resume.  There was no new "Attached scsi disk..."
>> message after resume, i.e. the SCSI stack didn't notice that fw-sbp2 had
>> to log in again after resume.
> 
> Great.
> 
>> It's also no problem to have a linkless 1394a hub connected during a
>> suspend/resume cycle.
>>
>> If I replug the disk from the card into the hub while the notebook is
>> asleep, the fw-core will destroy the old firewire unit on resume and
>> create a new one into which fw-sbp2 logs in; i.e. the old SCSI device is
>> destryed and a new SCSI device is created.
> 
> That's expected, though, and acceptable, I think.

Yes; although nodemgr in the old stack would hide such a topology change
from protocol drivers.

However, if devices are powered down during suspend and need their time
to come up again on resume, the device representation will most
certainly be destroyed and a new one created anyway.  Perhaps fw-sbp2
could be tweaked to survive one or three or so seconds absence of a
device.  Although that sounds like overkill for the suspend/resume case,
it would also be beneficial in the following situation:  Disk A is
connected and in use, a bunch of additional devices is plugged in, a
burst of resets happens and the drivers have difficulties to re-discover
disk A.

>> During one of the tests, pci_set_power_state failed with -EINVAL.  IIRC
>> the controller was not brought back again at resume because of the
>> non-zero return of pci_suspend.  Alas I didn't take not if reloading
>> fw-ohci fixed it or if I also had to eject and insert the card again.
> 
> Hmm, what would causee that to fail?

I have no idea.

>> However, there is one bigger problem:
>>
>> With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
>> OXUF 922 bridge), the kernel will lock up
>>   - right after resume if fw-sbp2 was loaded before suspend
>>   - or immediately when fw-sbp2 is modprobed after resume.
>> I couldn't get a panic message.  It seems to lock up instantaneously

(Just caps-lock and scroll-lock were blinking.)

>> when fw-sbp2 gets to work.  But it might actually have happend after
>> there was already SCSI access to the disk, because the bridge did at
>> least spin up the HDD in one test which I did after the bridge had the
>> HDD spun down.  (The panic also occurs if the HDD was already spinning.
>> It also occurs if the disk sits behind a hub.)
>>
>> There is no problem if I use the 1394b disk with fw-sbp2, unplug it,
>> suspend, resume, plug it back in again, and start using it again with
>> fw-sbp2.
> 
> Good.
> 
>> There is also no problem if I have the 1394b disk plugged in the hub,
>> use it with fw-sbp2, suspend, replug it into the card, and resume.
>> (That's obviously because due to the topology change, the old SCSI
>> device will be destroyed right after resume and a new SCSI device will
>> be created.)
> 
> Ok, that's a good observation. It may be that the life cycle rules of
> the scsi devices isn't working right under susped/resume.  Whenever
> the fw-sbp2 driver logs in to a device it creates and adds a new
> device to the scsi host.  This means that if  fw-sbp2 has to fall back
> to retrying login (which will be the case if the drive prunes the
> login after fw-sbp2 doesn't login after the suspend bus reset), it
> will leave an orphaned scsi device on the host.

Hmm, no, if SBP-2 reconnect fails, you call scsi_add_device with the
same *shost:c:t:l tuple.  The SCSI core finds both the existing target
and the existing LU and returns early from scsi_add_device, AFAICS.
That's also what the logs of the tests with the 1394a disk indicated.

> Maybe all we need is to test if a device already exists for the unit
> directory in question, and if it does, reuse that.

But it works OK with the 1394a disk.

I will check tomorrow if the gap count optimization which is enabled for
the pure 1394a setup somehow covers up a bug here.

(You can do table-based gap count optimization too if all present 1394b
nodes are only leaf nodes, not repeaters.  So I will enable this and see
if your busmanager code magically prevents the crash after resume.)

BTW, I'd like to fix this kernel hang before we forward the ROM restore
fix to Linus.
-- 
Stefan Richter
-=====-=-=== -==- -=--=
http://arcgraph.de/sr/



