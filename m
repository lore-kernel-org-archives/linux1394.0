Message-ID: <47235AD4.7030705@s5r6.in-berlin.de>
Date: Sat, 27 Oct 2007 17:35:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
References: <11810860252987-git-send-email-krh@redhat.com>	
	<466AD80C.6060802@s5r6.in-berlin.de>
	<59ad55d30706091352v92b825ch79924ba43a9d6cc8@mail.gmail.com>
	<466B1DE8.3010904@s5r6.in-berlin.de>
	<466C3BA6.9040602@s5r6.in-berlin.de>
	<46AB2C93.1090804@s5r6.in-berlin.de>
In-Reply-To: <46AB2C93.1090804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote on 2007-07-28:
> I wrote:
>>>>> With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
>>>>> OXUF 922 bridge), the kernel will lock up
>>>>>   - right after resume if fw-sbp2 was loaded before suspend
>>>>>   - or immediately when fw-sbp2 is modprobed after resume.
> 
> (This is with APM suspend-to-RAM.)
> 
>> The lock-up happens with
>>   - Apple Intel Mac mini in target disk mode (1394a)
>>   - Formac CD-RW (probably LSI/Symbios bridge, 1394-1995 or 1394a)
>>   - MacPower Icecube (OXFW911, 1394a)
>>   - MacPower Icecube+ (OXUF922, 1394b)
>>   - MacPower Igloo (OXFW912 bridge, 1394b)
>>   - VulcanTech DualDrive 2nd gen. (OXFW912 bridge, 1394b)
>>
>> Does *not* happen with
>>   - AVLab 2.5" kit (INIC-2430F, 1394b)
>>   - DViCO Momobay CX-1 (StorageLynx, 1394a)
>>   - DViCO Momobay FX-3A (StorageLynx rev A, 1394a)
>>   - IOI FWB-IDE01AB (INIC-2430L, 1394b)
>>   - MacPower Prefect II (PL3507, 1394a)
> 
> Retested after I updated this notebook to 2.6.22 + all my recent patches
> + gcc 4.2.1:
> 
>   - If suspended & resumed with fw-sbp2 loaded and the Icecube+
>     attached, locks up right after resume.  Still no panic message on
>     the console, only the CapsLock and ScrollLock LEDs are blinking.
> 
>   - Locks up when I load fw-sbp2 some time after resume, with Icecube+
>     attached, provided I had loaded and unloaded fw-sbp2 before suspend,
>     with Icecube attached.  It doesn't seem to matter how long I wait
>     between resume and reloading of fw-sbp2.  The lock-up appears to
>     happen instantaneously on module insertion.
> 
>   - Does not lock up if I modprobe fw-sbp2 some time after resume but
>     for the first time after boot (i.e. did *not* load fw-sbp2 before
>     suspend).  Nor does it happen if fw-sbp2 was loaded (or loaded and
>     unloaded) before but the Icecube+ was not connected.  It also does
>     not happen if I unload the firewire drivers before suspend and
>     reload them after resume.

Retested on a different machine:  Mac mini, 2.6.23 + all current
firewire patches, x86-64 SMP, suspend to RAM.

Like in the tests in July with the APM laptop, the mini suspends and
resumes with the AVLab, CX-1, or PrefectII connected just fine and is
able to access the HDD (or CD/DVD, respectively) after resume.  Though
after a suspend/resume cycle, problems to successfully log in and
inquire newly plugged-in devices seem to be much more frequent than usual.

Testing with the OXFW911 based Icecube turns out different than on the
APM laptop.  The mini resumes fine with the Icecube attached and can
access the disk after resume.  But when I turn the Icecube off some time
after that, the Scsi_Host, scsi_device and the sd block device don't
vanish.  Firewire-sbp2 does not log any of the usual messages from when
devices are plugged out or switched off.  The fw_device and fw_unit are
destroyed though, according to what is shown in sysfs.  It is possible
to unload the firewire-sbp2 module but the SCSI device will still be
there after that.  Subsequent accesses to the orphan SCSI device (e.g.
another suspend attempt which tries to power-manage the disk) will be
unsuccessful or, if firewire-sbp2 was unloaded, end in trouble like
system hang.

The Formac CD-RW, which crashed the APM laptop too, works fine like the
three other devices mentioned above.

A difference between the Icecube and all the other devices is that
fw-sbp2 can reconnect to these devices during resume, while reconnect
fails and re-login has to be performed when resuming with the Icecube.
I did only a few tests but it seems to happen all the time.

Anyway, looks like I will submit the config ROM restore fix to mainline
soon.
-- 
Stefan Richter
-=====-=-=== =-=- ==-==
http://arcgraph.de/sr/



