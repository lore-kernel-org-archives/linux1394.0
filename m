Message-Id: <200402112115.i1BLF4vg027906@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Debugging sbp2 device detection
In-Reply-To: <20040211001446.GA308@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 11 13:17:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net

On 10 Feb, Erik Andersen wrote:
> sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
> scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> ieee1394: unsolicited response packet received - no tlabel match
> ieee1394: unsolicited response packet received - no tlabel match

The errors occur at the level of the transaction layer, i.e. they
seem to be beneath of and out of control of sbp2 --- as far as I
understand. Looks like the login request from sbp2 gets actually
answered, but the transaction label in the answer does not match
that of the request. However I have personally no idea whose
fault it is and what to do about it.

Maybe it is worth to log the tlables or the whole packets that
float back and forth in this moment. (Enable verbose debug and
try to identify the transaction of the login attempt.)

Also, you might try really old drivers. I have the impression
that such kind of errors was less often reported when kernel
2.4.19 was common (ieee1394 rev 530). But maybe I am just
imagining this.

> I've never had any problems before with devices not
> being recognized...

So it doesn't seem to be a fault of the OHCI chip, like it was
recently discussed here for a specific TI chip. Or is it?
-- 
Stefan Richter
-=====-=-=-- --=- -=-==
http://arcgraph.de/sr/




