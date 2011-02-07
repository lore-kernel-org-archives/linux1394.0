Message-ID: <4D4FB7C8.7090501@ladisch.de>
Date: Mon, 07 Feb 2011 10:13:44 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 0/2] LaCie Firewire Speakers/Griffin FireWave support
References: <4D46933D.5050609@ladisch.de>
In-Reply-To: <4D46933D.5050609@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Jay Fenlason <fenlason@redhat.com>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

This driver version is, I hope, finished enough so that I can commit it
soon.

The FireWave's low-frequency processing makes me believe that this
device is prepared to accept two- and four-channel data, so I've enabled
this in the driver; but I'd still like to actually know if it works.
(If it does, adding support for the AC-3 decoding will be possible too.)

I haven't yet looked into volume controls.

Jay, are you OK with "Tested-by: Jay Fenlason <fenlason@redhat.com>"?

Stefan, if those firewire core bits are worth your notice :) , please
give an Acked-by for them.  


Regards,
Clemens



