Message-ID: <4D4C1F0E.6000802@ladisch.de>
Date: Fri, 04 Feb 2011 16:45:18 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Trying out the Griffin FireWave patch
References: <20110131224755.GC31494@redhat.com> <4D47C262.6020500@ladisch.de>
	<20110204151925.GC13236@redhat.com>
In-Reply-To: <20110204151925.GC13236@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Interestingly, snd_firewire_speakers does not autoload if I remove all
> the firewire modules and do a "modprobe firewire-ohci".  It does
> autoload if I unplug the FireWave and plug it back in.  Weird.

In theory, there shouldn't be a difference, as in both cases, a new
device is found after a bus reset.  In practice, what is the difference
in the outputs of udevmonitor?


Regards,
Clemens



