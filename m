From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: two iso questions
Message-ID: <20030121234322.A2299@morpheus>
References: <3E2D961C.7040700@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E2D961C.7040700@keyww.com>; from tgriggs@keyww.com on Tue, Jan 21, 2003 at 10:49:00AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 20:44:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> iso_stop, iso_shutdown, destroy_handle. Do all three need to be called 
> in order to terminate all xmission on that handle? What order?

iso_stop() is for *temporarily* halting transmission. It is the
opposite of iso_start(). (i.e. you can iso_start() again immediately
afterwards without doing another iso_init())

iso_shutdown() is the opposite of iso_init(). You'd need to call this
first if you want to change any of the buffer parameters, for
instance.

destroy_handle() completely shuts down raw1394.

All three functions automatically clean up for you.
i.e. iso_shutdown() automatically calls iso_stop(), and
destroy_handle() automatically calls iso_shutdown(), if necessary.
(and if your program terminates before destroy_handle(), the kernel
will take care of cleaning it all up for you)

I have recently added the restriction that transmit and receive packet
handlers should not call any raw1394 functions. (you *can* call any
raw1394 function from inside a handler, but the behavior will be
unpredictable). Instead, use the enum raw1394_iso_disposition return
codes to indicate what to do. See raw1394.h for an explanation of
their meanings - e.g. RAW1394_ISO_OK means "keep going,"
RAW1394_ISO_STOP means "stop immediately," etc...

> My main thread initializes two handles, one for multi-channel reception, 
> the other for transmission. Then two threads are spawned, one to 
> loop_iterate() on the recieve, the other to loop_iterate() on the 
> transmit. Will I need to do the poll thing to keep that safe? OR will it 
> be fine?

poll should not be necessary in this case. I've never tried to use
raw1394 from multiple threads, but it sounds like it will work. If you
have any problems let me know.

Regards,
Dan



