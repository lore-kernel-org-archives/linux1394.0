From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200612062330.kB6NUKFX016575@turbo.physics.adelaide.edu.au>
Subject: Re: [ANNOUNCE] New firewire stack
Date: Thu, 7 Dec 2006 10:00:20 +1030 (CST)
In-Reply-To: <59ad55d30612061524x7328a391y980848d683871adb@mail.gmail.com>
	from "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" at Dec 06,
	2006 06:24:06 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

> [Oops, I dropped the list by accident, re-adding]

:-)  I wondered, but only after I sent the reply - I didn't notice it
until then.

> On 12/6/06, Jonathan Woithe <jwoithe@localhost> wrote:
> > > > libraw1394 currently provides a callback interface for iso transport.  This
> > > > fits very well with the structure of many applications including freebob
> > > > (which itself is heavily influenced by the requirements of JACK).  What's
> > > > not clear from the brief look I had at the example code is whether the new
> > > > stack would support the callback model easily.  Presumedly you will support
> > > > poll()/select() on the descriptor which would allow a userspace library
> > > > (libraw1394's effective replacement) to implement callbacks.
> > >
> > > Exactly.  The simple example code just does a read on the fd, but poll
> > > is actually supported for more advanced uses, and a callback based
> > > mainloop can be based on top of this.
> >
> > Do you envisage application would talk to the kernel API directly or do you
> > intend that a userspace interface library (like libraw1394) be used instead?
> > Given the common need for things like callback interfaces I would expect
> > the library would be the way to go - even if it turns out to be a rather
> > thin wrapper in most cases.
> 
> I think the best way to do this is to make it a library as you say.
> This is how libraw1394 was done, and that's why it's feasible talking
> about replacing the entire stack - it's an abstraction layer between
> the kernel and userspace.  And it's easier to work with than raw
> ioctls.  Right now I'm looking into porting over libraw1394 to the new
> stack, and it's looking good.  I think the new iso features could
> easily be added as extra API, while keeping the exiting features
> working.

This sounds workable - so essentially libraw1394 will continue to be the
kernel-userspace library, with the enhanced capabilities of the new stack
showing up as additional API functions?  Sounds good to me.

Regards
  jonathan



