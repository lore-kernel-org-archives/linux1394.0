Message-ID: <5329B11A.2030502@ladisch.de>
Date: Wed, 19 Mar 2014 16:00:42 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
References: <5326B651.4070309@sakamocchi.jp>	<20140317150049.746e82e1@stein>	<53279837.9000100@sakamocchi.jp>	<89d82d32-87b4-418f-8d93-64821939270c@email.android.com>	<20140318143703.20e6ca15@stein>	<5329886E.50708@sakamocchi.jp>
	<20140319151936.4938fe32@stein>
In-Reply-To: <20140319151936.4938fe32@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> If all hardware and firmware complies with the standard, different gap
> counts on the same bus can only happen if a PHY is newly connected to a
> bus, if the formerly present PHYs had a gap count different from 63, and
> if the act of connecting the new PHY results in less than 2 bus resets in
> sequence.  This is quite unlikely.

We already have a workaround for a problem caused by a wrong gap count:
<http://git.kernel.org/linus/32eaeae>  (But that particular problem
would result in a log message.)

It is quite likely that some firmware initiates a bus reset by setting
IBR without explicitly resetting the gap count.  Not only has every DICE
firmware up until recently had this bug, but most TI PHY datasheets warn
against this, so this appears to be quite common.

> Either we have a bug in our implementation which prevents this gap count
> equalization from working as intended.  Or the Linux node is not Bus
> Manager on your bus, and the node which is Bus Manager in your situation
> neglects to check and equalize gap counts.

DICE devices do not try to become bus manager.  In theory, audio
interfaces are always used together with a PC, but it's possible that
M-Audio thought their bus manager was better than Microsoft's ...


Regards,
Clemens



