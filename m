Subject: sbp2 kernel 2.6.9 trouble
From: Nils Faerber <nils.faerber@kernelconcepts.de>
Message-Id: <1098984695.3914.11.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 04:45:53 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

[ I am not subscribed to this list... so in case you like to reply
please include my email in CC, thanks! ]

Hi!
I recently updated from my old and love-hated 2.4.27 kernel to vanilla
2.6.9 kernel. One of the reasons for doing so is the better ACPI sleep
support for my notebook (Asus L3800C).
Under 2.4.27 I had IEEE1394 more or less completely behaving as one
would epect it, i.e. working with all types of disks I have and also
doing fine multi-lun support with my external OX911 based dual bay case.

Using vanilla 2.6.9 with or without latest ieee1394 trunk gives me
various problems. First shocking experience was that the dual bay case
does not work anymore in any way. What happens is the following:

Oct 28 16:58:57 localhost kernel: ieee1394: Node changed: 0-01:1023 ->
0-00:1023
Oct 28 16:58:57 localhost kernel: ieee1394: Node changed: 0-00:1023 ->
0-01:1023
Oct 28 16:58:57 localhost kernel: scsi2 : SCSI emulation for IEEE-1394
SBP-2 Devices
Oct 28 16:58:58 localhost kernel: ieee1394: sbp2: Logged into SBP-2
device
Oct 28 16:58:58 localhost kernel: ieee1394: Node 0-00:1023: Max speed
[S400] - Max payload [2048]
Oct 28 16:58:58 localhost ieee1394.agent[7247]:      sbp2: already
loaded
Oct 28 16:58:58 localhost kernel: ieee1394: sbp2: scsi_add_device failed
Oct 28 16:58:58 localhost kernel: scsi3 : SCSI emulation for IEEE-1394
SBP-2 Devices
Oct 28 16:59:19 localhost kernel: ieee1394: sbp2: Error logging into
SBP-2 device - login timed-out
Oct 28 16:59:19 localhost kernel: sbp2: probe of 0030e001e5018dad-0
failed with error -16

Especially the "scsi_add_device failed" makes me wonder.
Most times I have to reboot after that because the whole 1394 subsys
does not react to anything anymore and/or the modules cannot be unloaded
anymore (rmmod hangs).

Single disk cases work almost as expected though not very stable. I have
a badly behaving case which needs "serialize_io=1" and if I forget this
option the ieee1394 subsys does not recover any more - I have to reboot.

So, this is mainly a bug report to let you know that there are some
issues ;) Any solution is of course welcome!

Anyway, keep up the good work!
And hopefully you know some easy way to fix the above...
If I can be of any further help please let me know!

CU
  nils faerber

-- 
kernel concepts          Tel: +49-271-771091-12
Dreisbachstr. 24         Fax: +49-271-771091-19
D-57250 Netphen          Mob: +49-176-21024535
--




