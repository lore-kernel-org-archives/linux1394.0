Message-Id: <1309080643.11717.1467313261@webmail.messagingengine.com>
From: "Clemens Ladisch" <cladisch@fastmail.net>
MIME-Version: 1.0
References: <20110625122757.7b838bf5@stein>
Subject: Re: firewire-cdev ABI: race between first get-info ioctl and bus
	reset events
In-Reply-To: <20110625122757.7b838bf5@stein>
Date: Sun, 26 Jun 2011 11:30:43 +0200
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> silently discard all bus reset events that happen before the first get-info ioctl.

This would be the most correct choice, because the returned bus reset information is, logically, more about the current state of the bus after the reset.


Regards,
Clemens



