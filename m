Subject: RE: New ISO xmit/recv API
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <NCBBIAJIAJDLHEFAALBMOEANDJAA.markknecht@attbi.com>
References: <NCBBIAJIAJDLHEFAALBMOEANDJAA.markknecht@attbi.com>
Message-Id: <1037757168.5309.377.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 19 17:54:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: markknecht@attbi.com
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-19 at 17:19, Mark Knecht wrote:
> Steve,
>    I don't know much about the actual use of Async Streams, i.e. - within
> the protocol, but it was my recollection that the 1394-2000 spec only
> defines one channel for Async Streams. (Again, from recollection channel
> 31.) My observation would be that it's a protocol issue for multiple users
> to share a single channel. Does this make sense?

The spec. defines channel 31 as a kind of global broadcast channel when
sending GASP format data.  However, I believe that there is nothing in
the spec. that forbids a protocol from allocating a channel from the IRM
and using it to send async. stream data.  To allocate channel other than
channel 31 for async. stream is to get it from the IRM and _not_
allocate any bandwidth from the IRM.

> 
>    I agree that the stack, in one form or another, should not preclude
> embedded solutions which may not be PCI based. However, those are usually
> money making operations (or attempt to be!) ;-) and could do some API work
> on their own to handle the lowest levels of talking with the chips.

And that's why my boss has my name next to several firewire tasks on our
product schedule. :)  I'm just trying to avoid inventing new APIs when I
don't really need to.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




