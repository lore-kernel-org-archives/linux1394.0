Subject: Re: image capture and hubs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030715215352.7285c4a7.billfink@mindspring.com>
References: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
	 <1056039562.6045.7079.camel@stevek> <1058191943.19313.33.camel@dan>
	 <20030715200132.3336b8a4.billfink@mindspring.com>
	 <1058315373.12833.5.camel@stevek.acms.com>
	 <20030715215352.7285c4a7.billfink@mindspring.com>
Message-Id: <1058363879.24319.93.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 06:58:20 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, mattp@lsil.com, kberg@pobox.com, Daniel.A.Christian@NASA.gov, linux1394-devel@lists.sourceforge.net

On Tue, 2003-07-15 at 21:53, Bill Fink wrote:

> At first glance that does seem to be an improvement.  I just did an
> svn update to version 1001, and I no longer get stuck in a bus reset
> loop if the DV device is powered on when I load the IEEE1394 drivers.
> However there seems to still be some weird interaction with the sbp2
> driver.  In the scenario I just described, if I run rescan-scsi-bus.sh,
> it won't detect my FireWire disk.  If I power off the DV device and
> then run rescan-scsi-bus.sh again, it will then find the FireWire
> disk.  I can then power on the DV device again and all is in a working
> state.

Thanks, Bill. Would you mind sending us the output of
/proc/bus/ieee1394/devices and dmesg after these steps?





