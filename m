Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<4416B19F.7040601@s5r6.in-berlin.de>
	<m3irqhxjw1.fsf@localhost.localdomain>
	<4416E069.9000702@s5r6.in-berlin.de>
	<m3d5goy7yw.fsf@localhost.localdomain>
	<44175A18.3040008@s5r6.in-berlin.de>
	<20060315084446.GB4128@pirates.ivistar.de>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <20060315084446.GB4128@pirates.ivistar.de>
Message-ID: <m34q20xdis.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 15 01:30:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Micklei <andreas.micklei@ivistar.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

        Hello Andreas,

andreas.micklei@ivistar.de (Andreas Micklei) writes:
> I haven't really followed this thread (I only briefly scan this
> mailinglist), so I am not sure if I understand the reported symptoms
> correctly. However if there is anything I can check let me know.

Well if I plug mine (4th gen photo) with the latest apple firmware and an
unpatched kernel I get this:

ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
  Vendor: Apple     Model: iPod              Rev: 1.62
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 00
 0:0:0:0: Attached scsi generic sg0 type 14
sda: Spinning up disk......ready
SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 00 08 00 00
sda: assuming drive cache: write through
SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 00 08 00 00
sda: assuming drive cache: write through
 sda: sda1 sda2
sd 0:0:0:0: Attached scsi removable disk sda
end_request: I/O error, dev sda, sector 117210237
Buffer I/O error on device sda2, logical block 117129912
Buffer I/O error on device sda2, logical block 117129913
Buffer I/O error on device sda2, logical block 117129914
end_request: I/O error, dev sda, sector 117210237
Buffer I/O error on device sda2, logical block 117129912
Buffer I/O error on device sda2, logical block 117129913
Buffer I/O error on device sda2, logical block 117129914
end_request: I/O error, dev sda, sector 117210237
Buffer I/O error on device sda2, logical block 117129912
Buffer I/O error on device sda2, logical block 117129913
Buffer I/O error on device sda2, logical block 117129914
end_request: I/O error, dev sda, sector 117210237
Buffer I/O error on device sda2, logical block 117129912
end_request: I/O error, dev sda, sector 117210237
end_request: I/O error, dev sda, sector 117210237
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80326
end_request: I/O error, dev sda, sector 80327
end_request: I/O error, dev sda, sector 80328
end_request: I/O error, dev sda, sector 80329
end_request: I/O error, dev sda, sector 80330
end_request: I/O error, dev sda, sector 80331
end_request: I/O error, dev sda, sector 80332


At this stage the ipod doesn't respond anymore to anything...

Note that according to the usb list not all ipods were created equal.
So I guess if you want to try something, update your firmware to the latest
release and give it a whirl.
-- 
Mathieu Chouquet-Stringer



