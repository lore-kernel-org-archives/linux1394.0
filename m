From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: setting the port
Message-ID: <20030122012421.A2529@morpheus>
References: <3E2DAA3E.90401@keyww.com> <20030121234905.B2299@morpheus> <3E2E322E.3050005@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E2E322E.3050005@keyww.com>; from tgriggs@keyww.com on Tue, Jan 21, 2003 at 09:54:54PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 22:25:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

> Right. But does the get_port_info set anything? Looking at the code,
> it doesn't look like it does. Though I didn't look _all_ the way
> through the executiong path. I don't understand why, even after
> reading the main.c in libraw, that a program, if it is willing to
> assume there is exactly one card present and is going to attach the
> handle to that card come heck or highwater, would need to call
> get_port_info().

OK, you got me there :). From my reading of the code, it looks like
get_port_info is indeed unnecessary. So, if all you want to do is
attach to the first card, the following should suffice:

do {
	raw1394_set_port(handle, 0);
} while (errno == ESTALE || errno == EINTR);

if(errno) {
	perror("raw1394_set_port");
	return -1;
}

The loop around ESTALE/EINTR is still necessary, because set_port()
internally calls read() and write(), which can return EINTR, and
you'll get ESTALE if a bus reset happens during set_port().

> Wouldn't it be easier to have an API that was analagous to fopen()?
> Where the get_handle() and the set_port() were done in the same api?

Ya know, that's a pretty darn good idea :). I'd like one of the
original raw1394 authors to comment on this (Andreas Bombe or Manfred
Weihs) since this is really on their turf.

In the meantime you could wrap the whole process in a function like
this (untested...):

raw1394handle_t raw1394_open_port(int port)
{
	raw1394handle_t handle = raw1394_new_handle();
	if(!handle)
		return -1;

	do {
		raw1394_set_port(handle, port);
	} while(errno == ESTALE || errno == EINTR);

	if(errno)
		return -1;

	return handle;
}

I think the reason raw1394 doesn't offer this itself is probably
because the authors were envisioning GUI programs that would let you
choose the correct card from a list supplied by get_port_info(). But
in the case of a non-interactive command-line program, where you
already know which card you want to bind to, the set_port() stuff just
gets in the way.

Regards,
Dan



