Message-ID: <4AFD15FC.1070404@s5r6.in-berlin.de>
Date: Fri, 13 Nov 2009 09:17:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] allow setting of adapter quirks at module load time
References: <20091112224745.GB3473@redhat.com>
In-Reply-To: <20091112224745.GB3473@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> When attempting to debug an odd issue on some questionable hardware, I
> wrote this patch to allow me to disable dual buffering on ISO
> reception at module load time.

I will propose a patch RSN which lets userspace drivers to choose
between packet-per-buffer and dual-buffer when they create an IR context
and directs present libraw1394 and libdc1394 to packet-per-buffer
always, but...

> It might be useful to someone else someday.

...I tend to agree nevertheless.

> As an added bonus, it also allows the bus reset packet quirk
> to be manually enabled as well.
> 
> Note that quirks as implemented here apply to all all the firewire
> adapters in a system,

Actually, the parameter can be set anytime and it becomes effective
during pci_probe().  Hence you can do tricks like this:
# ls /sys/bus/pci/drivers/firewire_ohci/
0000:03:02.0  0000:06:07.4  bind    new_id     uevent
0000:04:00.0  0000:07:00.0  module  remove_id  unbind
# echo -n 0000:03:02.0 > /sys/bus/pci/drivers/firewire_ohci/unbind
# echo 1 > /sys/module/firewire_ohci/parameters/quirks
# echo -n 0000:03:02.0 > /sys/bus/pci/drivers/firewire_ohci/bind

> which might matter if someone were using this for anything other
> than debugging.

It should be used for nothing else than debugging.  We do not want to
happen that users need to or are told to play around with module
parameters.  The linux1394 driver stack long suffered from the "it
doesn't work but you can hack around it by this module parameter" pest.
-- 
Stefan Richter
-=====-==--= =-== -==-=
http://arcgraph.de/sr/



