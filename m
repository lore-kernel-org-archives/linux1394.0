From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: isochronous bandwith
Message-ID: <20030502164113.B14367@morpheus>
References: <3EB159F6.3010409@gmx.de> <LCEIIHMNDMMNBIKJGOEKCENCDKAA.matt.pujol@lsil.com> <20030502153422.A14163@morpheus> <1051907223.1903.3499.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1051907223.1903.3499.camel@stevek>; from kinnebergsteve@acmsystems.com on Fri, May 02, 2003 at 01:26:59PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 13:42:50 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> This is purely speculation, so take this posting with an adequate sized
> grain of salt....

Makes a lot of sense to me!

I wish someone could point to a part of the OHCI spec that discusses
this limit. It's a serious problem because when the limit is reached,
*all* DMA transmit contexts freeze (go to sleep), and I have not found
a way to re-activate them without completely re-loading the ohci1394
driver. (setting the 'wake' bit of the DMA context control register
does not re-start the context). This opens a sort of
"denial-of-service" attack where any user can shut down the OHCI card
simply by stuffing the iso transmit queue with too much data!

Ideally, we should add code to the ohci1394 driver that checks the iso
transmit queues to prevent this from happening. But I'd like to know
more about what causes this freeze condition before I do
that...

Regards,
Dan



