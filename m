Message-ID: <55481.64.6.108.100.1097700445.squirrel@www.dennedy.org>
Subject: Re: multiple cameras on firewire
From: <dan@dennedy.org>
In-Reply-To: <416D6308.4090203@controlnet.com>
References: <ckjjlq$kk6$1@sea.gmane.org>
        <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org>
        <416D6308.4090203@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 13 13:48:24 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: m.evans@rdg.ac.uk, linux1394-devel@lists.sourceforge.net

Mark Knecht wrote:
> There should be no technical 1394 reason that it cannot be done. I've
> done it with a small camera design we did at Phoenix in 1997. That said
>  there are a number of things people have to watch out for:

Actually, there is a very simple technical reason when it cannot be done:
the DV camera does not implement the plug control registers specified in
IEC 61883-1.
> 1) Many small cameras are bus powered. Make sure that you supply power
> either through your PC or through a powered hub.
>
> 3) Depending on the resolution and frame rate of the camera you may run
>  out of bus bandwidth so start small and work your way up.

This information sounds like IIDC, not DV. Yes, I would be quite surprised
to see an IIDC camera that does NOT implement the register for channel
selection! But the original post was about his DV camera.
> 2) Many small, cheap, badly designed cameras transmit on a specific
> hardwired Iso channel. You cannot put two of these cameras on the same
> bus as they step on each other. At a minimum the camera much allocate
> an  Iso channel of it's own.

Yep, it seems many DV cameras (most?) only operate on 63 and async reads
on the master plug control registers simply times/errs out.
> I just got Kino working for the first time last week. At least I Was
> able to get live video across the bus. Haven't done anythign else with
> it, but I was impressed that it came up so easily.

Thanks, we have received quite a lot of complements. The 1394 kernel
modules' hotplug support I added helped a lot with ease of use. So did
devfs, but then that had to change and we do not currently have the same
ease-of-use with udev. Once we can move to libiec61883 and remove dv1394
from the picture, ease-of-use restores once again as only /dev/raw1394 is
needed, and then I can start removing 1394 configuration options from apps
:-)





