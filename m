From: Ben Collins <bcollins@debian.org>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
Message-ID: <20021021172307.GC536@phunnypharm.org>
References: <20021020170611.GG696@phunnypharm.org> <m3smyzwwsl.fsf@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <m3smyzwwsl.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:24:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

> > > The previous scheme provided a fair bit of flexibility though... you
> > > could allocate a packet as part of a larger struct, and thus avoid
> > > seperately allocating a packet.
> > 
> > If our lowlevel subsystem does not allocate packets efficiently enough,
> > then something is wrong with our lowlevel subsystem, don't you think?
> > 
> > I don't want packet allocation optimizations to be in the highlevel
> > drivers. Speed improvements should be realized throughout the system.
> 
> I wasn't worried about speed issues, it was more a matter of having
> fewer possible failures... if you have to allocate a request you could
> either do:
> 
>         request = kmalloc(sizeof *request, GFP_KERNEL);
>         if (request == NULL)
>                 return NULL;
>         hpsb_packet_init(&request->packet);
>         [rest of initialization]
> 
> where the packet is embedded in the request struct and
> hpsb_packet_init() can't fail, or
> 
>         request = kmalloc(sizeof *request, GFP_KERNEL);
>         if (request == NULL)
>                 return NULL;
>         request->packet = hpsb_packet_alloc(20);
>         if (request->packet == NULL) {
>                 kfree(request);
>                 return NULL;
>         }
>         [rest of initialization]
> 
> I think the first case is simpler to work with - fewer error paths,
> less stuff to remember to clean up.

I think this is better:

void myhandler(hpsb_handle_t handle, void *data) {
	struct myrequest *request = data;
	/* Check success, handle data, etc. */
	....
	return;
}
....
void some_other_func() {
	....

	request = kmalloc(sizeof *request, GFP_KERNEL);
	if (request == NULL)
		return NULL;
	....
	hpsb_write_new(host, node, addr, (etc), myhandler, request);

	....
}

The return of hpsb_write_new would be irrelvant. The myhandler() functon
will be called for success or failure, and there it would check for
status and handle any events. If the driver wanted to use it's own
buffer for the hpsb_write_new(), It would pass that as a flag to this
function.

IOW, I don't see any reason for the highlevel drivers to allocate a
packet in the way you describe. If we ran out of memory and the
kmemcache allow failed, it would set the handler status to ENOMEM, and
myhandler() would be able to deduce that information.



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



