Date: Fri, 22 Jun 2012 16:52:26 +0400
From: Igor Kuzmin <parafin@ximea.com>
Subject: Re: suggestion to change 2 things in libraw1394's isochronous
	buffer handling
Message-ID: <20120622165226.3ac8793b@darkhorse>
In-Reply-To: <4FE46451.4000708@ladisch.de>
References: <20120622144801.47c9866a@darkhorse> <20120622140723.5e7d18db@stein>
	<4FE46451.4000708@ladisch.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Fri, 22 Jun 2012 14:25:53 +0200
Clemens Ladisch <clemens@ladisch.de> wrote:

> >> second - disables packet alignment (which is implemented
> >> somewhat strange) in it.
> >> second one actually can save some memory (and library user can always
> >> round max packet size himself if it's needed for some reason).
> >>
> >> -	handle->iso.max_packet_size = round_to_power_of_two(max_packet_size);
> >> +	handle->iso.max_packet_size = max_packet_size;  
> >
> > Hmm, I have to think about the implications of this second change.
> >
> > The rounding up was introduced for an extremely well documented reason:
> > http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=commitdiff;h=7096501f0d4d40ad4df67e250e66e3db16de2832  
> 
> The only reasonable reason for rounding to a power of two (instead of
> something smaller like the cache line size) is to avoid having packets
> that cross a page boundary.  The OHCI driver should handle this
> correctly, but I know of no driver or application that would use this,
> so it's rather untested.

Since we use it and so tested it, I can say that it works with new
Firewire stack. I think old one had problems with page boundaries (at
least it can't handle packets larger than 4K, Juju on the other hand
doesn't care).



