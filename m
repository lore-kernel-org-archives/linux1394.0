From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Isochronous resource manager interoperability
Message-ID: <20030305235144.A9905@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 20:52:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Oops, this should have gone out to the list also...

* John Nagle (nagle@animats.com) wrote:
>      On a bus reset, isochronous channel allocations get reset,
> right?  "libraw" clients don't hear about bus resets, do they?
> There's a problem there.

libraw clients can register a callback to be notified on bus resets.

I'm not 100% sure where we want to draw the line between "mechanism"
and "policy" here. libraw's stated purpose is to let applications
communicate on the 1394 bus. One could argue that libraw has no
business doing channel allocation - it's the application's
responsibility to obey the specs. (just like the kernel TCP stack
doesn't enforce any particular rules about HTTP or FTP, it's purely up
to the application).

On the other hand, we don't want every application developer to have
to re-invent the same code for doing resource management. Therefore it
might be a good idea to make libraw handle this stuff. (I'd prefer
resource allocation to be the responsibility of libiec61883, which is
definitely a "policy" library rather than a "mechanism", however it is
my understanding that even non-61883 applications will need this
code...).

In any case, I strongly believe that whatever choice we make, libraw
should still allow applications to intentionally violate the spec if
they want (i.e. any behind-the-scenes resource management must have an
'off' switch). I don't expect many applications to want to do this,
but IMHO we need to keep libraw as transparent as possible, for those
who want to use it for truly "raw" bus access.

I'd hate to have yet *another* 1394 user-space library hanging
around... We could have a companion package to libraw1394, like
libpolicy1394 or something... Or, we could implement full resource
allocation in libraw itself, but make it an option that you can turn
off.

Regards,
Dan



