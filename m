Message-ID: <47B7530E.5090100@s5r6.in-berlin.de>
Date: Sat, 16 Feb 2008 22:18:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: SBP-2 Protocol Testing
References: <1203189787.8658.4.camel@home-desk>	<47B73EFD.5070508@s5r6.in-berlin.de>	<1203192425.8658.9.camel@home-desk>	<47B74937.3030906@s5r6.in-berlin.de>
	<1203195531.8658.18.camel@home-desk>
In-Reply-To: <1203195531.8658.18.camel@home-desk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sean Bruno <sean.bruno@dsl-only.net>
Cc: linux1394-devel@lists.sourceforge.net

Sean Bruno wrote:
> Do you think an IOCTL interface would be too primitive for this
> purpose or should I stick with sysfs?

sysfs has its limits but is straight-forward for low requirements.
An ioctl interface would obviously be more powerful but probably also
have bigger overhead WRT lines of code.  Then there are also netlink,
configfs, and who knows what other interfaces.

BTW, in case you come across this:  One SBP-2 feature you will have a
hard time to test with the Linux initiators right now is dynamically
appended ORB lists.  fw-sbp2 doesn't implement them for now, and sbp2's
implementation of them is buggy in several ways (hence disabled per
default -> SCSI queue depth = 1).
-- 
Stefan Richter
-=====-==--- --=- =----
http://arcgraph.de/sr/



