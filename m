Reply-To: <markknecht@attbi.com>
From: "Mark Knecht" <markknecht@attbi.com>
Subject: RE: New ISO xmit/recv API
Message-ID: <NCBBIAJIAJDLHEFAALBMOEANDJAA.markknecht@attbi.com>
MIME-Version: 1.0
In-Reply-To: <1037753386.5309.353.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 19 17:20:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Steve,
   I don't know much about the actual use of Async Streams, i.e. - within
the protocol, but it was my recollection that the 1394-2000 spec only
defines one channel for Async Streams. (Again, from recollection channel
31.) My observation would be that it's a protocol issue for multiple users
to share a single channel. Does this make sense?

   I agree that the stack, in one form or another, should not preclude
embedded solutions which may not be PCI based. However, those are usually
money making operations (or attempt to be!) ;-) and could do some API work
on their own to handle the lowest levels of talking with the chips.

   Just my thoughts.

Cheers,
Mark



-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Steve
Kinneberg
Sent: Tuesday, November 19, 2002 4:50 PM
To: Dan Maas
Cc: Linux1394dev
Subject: Re: New ISO xmit/recv API


On Mon, 2002-08-26 at 21:33, Dan Maas wrote:
> I am curious to hear from other users of ISO transmission and
> reception, since I am only familiar with DV and MPEG-2. Possible

Dan,
Sorry for not speaking up earlier, but I do have a couple questions
rather than comments.

I'm looking at the ISO receive from the from the perspective or
receiving asynchronous streams.  For anyone not familiar with async.
streams, they are packets with an iso packet format that get transmitted
by the async. logic of the link layer chip and received by the iso logic
in the link layer chip.  Async. streams can be quite sporadic.  Given
that, does your ISO API allow for something like the OHCI chip's
packet-per-buffer mode?  Is it just as simple as setting the
irq_interval to 1 when initializing for receive?  My interest in async.
stream support comes from converting eth1394's ARP mechanism to use GASP
(Global Async. Stream Packet).

Also, can multiple users share receiving a single channel?  Again, this
is something that would probably apply more to async. stream data rather
than normal ISO data.


Another issue that I'm contending with is a driver for a non-PCI 1394
link layer chip (TI's TSB12LV32).  The old talk/untalk, listen/unlisten
interface would actually work with this chip (once I get a driver
written).  I realize that I'm probably one of a very small number of
people interested in such a thing, but supporting non-PCI chips may be
of use for the uCLinux users at some point in time.

Thanks,
--
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com



-------------------------------------------------------
This sf.net email is sponsored by: To learn the basics of securing
your web site with SSL, click here to get a FREE TRIAL of a Thawte
Server Certificate: http://www.gothawte.com/rd524.html
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




