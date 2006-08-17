Message-ID: <44E487CE.5080301@lewis.ch>
Date: Thu, 17 Aug 2006 17:14:22 +0200
From: "Michael W. Lewis" <michael@lewis.ch>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch> <44DB6C97.5090602@s5r6.in-berlin.de>
In-Reply-To: <44DB6C97.5090602@s5r6.in-berlin.de>
Reply-To: michael@lewis.ch
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

Hello Stefan,

Thanks for the answers. I continue to have the problem.

For a time, I managed to get the system to "maintain" the device ids
(/dev/sdxN) by changing the hal/udev "should_mount" policies to "false" and
leaving the machine fairly idle (no X). "Scsi hosts" continued to be
"consumed", but not the dev names (doing I/O while this change happened caused
many kinds of I/O errors).

But that only worked as long as I didn't run KDE. While running KDE, it seems
arbitrary whether (and when) a scsi host and/or dev names change.

Situation:

I have two enclosures with Genesys Logic chips in them which worked fine
connected to an Acer Travelmate integrated Firewire controller.

Now they are connected to a Genesys PCI card (using 2 of the 3 I/Fs) on a
different machine running SuSE Linux 10.1, kernel 2.1.16.21-0.13.

When I turn on the device, one after the other (machine booted up with the
devices unpowered), I get:

Turn on device 1:
Aug 17 16:34:01 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 17 16:34:02 kernel: sdb: got wrong page
Aug 17 16:34:02 kernel: sdb: assuming drive cache: write through
Aug 17 16:34:02 kernel: sdb: got wrong page
Aug 17 16:34:02 kernel: sdb: assuming drive cache: write through

Turn on device 2:
Aug 17 16:34:43 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 17 16:34:43 kernel: ieee1394: sbp2: Error reconnecting to SBP-2 device -
reconnect failed
Aug 17 16:34:50 kernel: sdc: got wrong page
Aug 17 16:34:50 kernel: sdc: assuming drive cache: write through
Aug 17 16:34:50 kernel: sdc: got wrong page
Aug 17 16:34:50 kernel: sdc: assuming drive cache: write through

Turn off device 2:
Aug 17 16:35:52 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 17 16:35:52 kernel: ieee1394: sbp2: Error reconnecting to SBP-2 device -
reconnect failed

Turn off device 1:
Aug 17 16:36:06 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 17 16:36:07 kernel: ieee1394: Error parsing configrom for node 0-01:1023

Turn on device 2:
Aug 17 16:36:29 kernel: ieee1394: Error parsing configrom for node 0-01:1023
Aug 17 16:36:30 kernel: sdb: got wrong page
Aug 17 16:36:30 kernel: sdb: assuming drive cache: write through
Aug 17 16:36:30 kernel: sdb: got wrong page
Aug 17 16:36:30 kernel: sdb: assuming drive cache: write through
Aug 17 16:36:35 kernel: reiserfs: using flush barriers

Turn on device 1:
Aug 17 16:37:27 kernel: sdc: got wrong page
Aug 17 16:37:27 kernel: sdc: assuming drive cache: write through
Aug 17 16:37:27 kernel: sdc: got wrong page
Aug 17 16:37:27 kernel: sdc: assuming drive cache: write through
Aug 17 16:37:31 kernel: reiserfs: using flush barriers
Aug 17 16:37:33 kernel: reiserfs: using flush barriers
Aug 17 16:37:36 kernel: reiserfs: using flush barrier

Q1: Turning on the devices in the reverse order causes them to get the device
(/dev/sdb - /dev/sdc) of the other (or any free target). Shouldn't something
in the system be trying to give the same targets to previously seen devices?

Q2: "Something" is mounting the partitions (cf. reiserfs: using flush
barriers), even though fstab contains "noauto" for most of the /def/sdX
devices and the hal/udev "should_mount" hints are set to false for usb and
ieee1394 devices (but not for mmc, ide, sata, platform and pcmcia). Does
anyone have any idea which component might be triggereing the mounts?

A more meaningful message (details!!) than "Error parsing configrom" might
help ieee1394 laymen like me to get a handle on what is happening here!

There is no reason that I can see for bus resets, nor am I aware of any.

Q3: What can I do to increase tracing and/or debugging information so that I
can get a handle on this problem???

(Unless there is no better way, I prefer to avoid rebuilding kernels so that
SuSE/Novell can't back off when I have a problem which they should address.)

And I apologise if I confused anyone with my "standard disclaimer" of "This
message may contain privileged and/or confidential information..." which I
forgot to delete during composition.

Any help will be greatly appreciated.

TIA

Regards, Mike
------------------------------------------------------------

Stefan Richter wrote:
> Michael W. Lewis wrote:
>> Hello Kyle,
>>
>> Did you ever get a resolution to this problem?
>>
>> I have a Novell/SuSE 10.1 and it is giving me the same
>> pains. I can't see what is reprobing the bus and causing
>> existing devices to be "re-installed".
> 
> Bus resets do. Bus resets happen if something is plugged in or out, 
> connected devices are switched on or off, connected devices make 
> internal functional units available or unavailable, a bus managing 
> software issues bus resets --- or if there are electric problems 
> (electromagnetic interference or otherwise very bad signal quality or 
> unstable ICs).
> 
>> I also keep getting "new" scsi host adapters. After two
>> hours its up to scsi24 (and /dev/sdx)!!!
> 
> If the bus reset condition remains as short as it normally should do, 
> ieee1394 and sbp2 are able to reconnect an existing unit to the same 
> device file.
> 
> But if ieee1394 cannot determine the GUID of a node after bus reset or 
> if sbp2 cannot reconnect or re-login, then the device file will 
> inevitably vanish (provided the last user closed it). If the FireWire 
> unit is discovered again later, a new SCSI host and device file will be 
> created for it. The SCSI stack will inevitably hand out a new host 
> number but that shouldn't bother anybody because the H:C:I:L tuple as 
> known from SCSI Parallel Interface is meaningless for all other SCSI 
> transports anyway.
> 
> I am thinking about extending sbp2 to keep a suspended unit around for a 
> limited time in case ieee1394 discovers it again, e.g. if a cable was 
> inadvertently pulled out but plugged back in quickly.
> 
>> SuSE 9.x didn't do this...
> 
> Did you run it on the exact same hardware? What kernel was it based on?
> 
>> This message may contain privileged and/or confidential
>> information.
> 
> Then you shouldn't send it to lists.sourceforge.net. :-)





