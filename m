From: Erik Andersen <andersen@codepoet.org>
Subject: Debugging sbp2 device detection
Message-ID: <20040211001446.GA308@codepoet.org>
Reply-To: andersen@codepoet.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 16:16:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Is there any sortof procedure one should follow when trying
to debug an sbp2 device?

I have an exabyte VXA tape drive on loan for evaluation, and
while I can see the device via gscanbus, the sbp2 layer simply
will not acknowledge its existance...

Loading the sbp2 modules gives:

sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: unsolicited response packet received - no tlabel match
ieee1394: unsolicited response packet received - no tlabel match

Loading with sbp2_force_inquiry_hack=1 gives:

sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: sbp2_firmware_revision = 120
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

Any other suggestions?  I've hacked about a bit with the 1394
drivers, but I've never had any problems before with devices not
being recognized...  Is this perhaps a badly designed product or
a problem in the 1394 layer?  Any suggestions on how I should try
to proceed?  Send it back to the vendor and say no-thanks since
it doesn't work with Linux?

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



