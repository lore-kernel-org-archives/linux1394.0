From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: isochronous bandwith
Message-ID: <20030502153422.A14163@morpheus>
References: <3EB159F6.3010409@gmx.de> <LCEIIHMNDMMNBIKJGOEKCENCDKAA.matt.pujol@lsil.com>
Mime-Version: 1.0
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKCENCDKAA.matt.pujol@lsil.com>; from mattp@lsil.com on Fri, May 02, 2003 at 12:22:51PM -0600
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 12:47:59 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Matthias Wenzel <maZZoo@gmx.de>, linux1394-devel@lists.sourceforge.net

* Matt Pujol (mattp@lsil.com) wrote:
> You could design your app to use more than one isoc channel.  It
> wouldn't even have to be non-compliant.

On the OHCI card, the maximum iso packet size when using two channels
is less than half of the maximum iso packet size with one channel. (I
guess there is some kind of per-channel overhead). I'm not sure
whether this is a limitation of the 1394 bus or an internal limitation
in the OHCI card. But, you might not achieve higher bandwidth with
more channels.

Regards,
Dan



