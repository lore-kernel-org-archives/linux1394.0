From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: affect of plugging/unplugging running isoc apps
Message-ID: <20030402234534.A14751@morpheus>
References: <3E8B125E.2010408@keyww.com> <20030402133126.A13127@morpheus> <3E8B8B34.7080004@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E8B8B34.7080004@keyww.com>; from tgriggs@keyww.com on Wed, Apr 02, 2003 at 05:15:32PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 20:53:41 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Travis:

* Travis Griggs (tgriggs@keyww.com) wrote:
> 1) raw1394_set_bus_reset_handler(handle, myResetHandler) is of the "old 
> school" api. The kind where you set it and it returns the old handler, 
> rather than returning any sort of error condition, like the 
> iso_xmit_init does. Would be eventually preferrable to have all of the 
> handler setting functions behave similiarily (preferrably along the 
> rawiso api lines)?

I don't think set_bus_reset_handler() needs to have an error return;
it can't fail. iso_*_init() are special because they need to allocate
memory and a DMA context, which may fail if these resources are
unavailable.

> 2) As near as I can tell from reading the libraw source, there is an 
> initial handler which makes the sole call:
> raw1394_update_generation(handle, generation);
> If I do my own handler, do I need to include this line? 

No idea. It could be an oversight in libraw1394. My intuition would be
that if the default handler does this, then maybe libraw1394 should
automatically call update_generation() independent of the handler. But
I'm not sure.

> 3)  there is a raw1394_busreset_notify(handle, notify_off_on) api. I did 
> not seem to need to call it? When would I. What's it for?

Again no idea, sorry...

> 4) Dan, you mentioned that the send AND receive contexts freeze up on 
> bus reset. I'm only seeing the transmission ones affected.

OK, that's probably the case then. I remember transmission freezing,
and just assumed reception would do the same.

> 5) Finally, my handler is calling the iso_shutdown, and then xmit_int 
> and xmit_start. I haven't tried doing just a stop and a start.

Which, as you report later, didn't work :(. I may be able to fix this
by going over the ohci1394.c code for xmit_start(). Perhaps it needs
to re-set more of the registers. shutdown/init is very drastic (you
dump and re-allocate the entire DMA buffer), and ideally should not be
necessary. I'll look at this when I have some time. (unfortunately I'm
buried in other work at the moment). If you want to look yourself, I'd
suggest comparing the code in xmit_init() and xmit_start() to see what
steps xmit_start() may be missing.

For now I would stick with shutdown/init, but hope that it will
eventually only require stop/start. (in fact, in dv1394 I once tried
to have the driver itself detect bus resets and start DMA again
automatically - I couldn't get it to work reliably, but I think this
would be the best approach... Maybe it will work now that ohci1394 has
undergone more bug fixing in the bus reset department...)

> Is there any way we could begin to put some documentation together
> for the raw1394 apis.

Sure. There is a SGML file in the libraw1394 distribution that
contains a rudimentary developer's manual. If you have the right
software installed, you can generate HTML, PDF, and other formats from
the SGML source. (look in the Makefile - I think the command is "make
docs" or "make pdfdocs")

I actually did write some documentation for rawiso, but it was
accidentally dropped during a merge step somewhere. I put the
generated HTML files here (see Chapter 4- Isochronous Transmission and
Reception). It is fairly up-to-date but missing some of the newest
features (e.g. multi-channel reception and write()-style
transmission):

http://dcine.dyndns.org/stuff/libraw1394-doc/

Long-term I plan one more addition to the rawiso API, which will be a
"manual" mode where you explicitly queue and de-queue packets instead
of using a handler. This is necessary for supporting digital still
cameras and other applications that currently rely on video1394, and
will enhance the performance of IEC-61883 applications (by allowing
them to buffer data directly in the DMA region). The "manual" API will
be an optional enhancement and will not change the existing API at
all.

I also plan to add the ability to change transmission and reception
channels without doing a full shutdown/init.

Regards,
Dan



