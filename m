Subject: Re: Isochronous resource manager interoperability
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030305235144.A9905@morpheus>
References: <20030305235144.A9905@morpheus>
Message-Id: <1046931130.1043.54.camel@titanium>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 22:13:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2003-03-05 at 20:51, Dan Maas wrote:
> Oops, this should have gone out to the list also...
> 
> * John Nagle (nagle@animats.com) wrote:
> >      On a bus reset, isochronous channel allocations get reset,
> > right?  "libraw" clients don't hear about bus resets, do they?
> > There's a problem there.
> 
> libraw clients can register a callback to be notified on bus resets.
> 
> I'm not 100% sure where we want to draw the line between "mechanism"
> and "policy" here. libraw's stated purpose is to let applications
> communicate on the 1394 bus. One could argue that libraw has no
> business doing channel allocation - it's the application's
> responsibility to obey the specs. (just like the kernel TCP stack
> doesn't enforce any particular rules about HTTP or FTP, it's purely up
> to the application).
> 
> On the other hand, we don't want every application developer to have
> to re-invent the same code for doing resource management. Therefore it
> might be a good idea to make libraw handle this stuff. (I'd prefer
> resource allocation to be the responsibility of libiec61883, which is
> definitely a "policy" library rather than a "mechanism", however it is
> my understanding that even non-61883 applications will need this
> code...).
> 
> In any case, I strongly believe that whatever choice we make, libraw
> should still allow applications to intentionally violate the spec if
> they want (i.e. any behind-the-scenes resource management must have an
> 'off' switch). I don't expect many applications to want to do this,
> but IMHO we need to keep libraw as transparent as possible, for those
> who want to use it for truly "raw" bus access.
> 
> I'd hate to have yet *another* 1394 user-space library hanging
> around... We could have a companion package to libraw1394, like
> libpolicy1394 or something... Or, we could implement full resource
> allocation in libraw itself, but make it an option that you can turn
> off.
> 
> Regards,
> Dan

Dan,
Allocating resources is just a matter of issuing compare-and-swap lock
requests on the appropriate resource register in the IRM.  I think that
libraw could supply convenience functions for the allocations and
deallocations.  I also think that the application will need to be
responsible for reallocating the resources after a bus reset because the
reallocation may potentially fail.  This will allow applications the
ability to violate the spec and not make the allocations should they
choose to do so.  These convenience functions could also take care of
any bit shifting or math needed for the allocation.

Just my 2 cents.
-- 
Steve Kinneberg <kberg@pobox.com>




