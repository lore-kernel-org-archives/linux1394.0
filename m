Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030619155611.GE542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org>
	<1055961041.6044.7069.camel@stevek>
	<20030619025352.GZ542@hopper.phunnypharm.org>
	<1055997099.1363.110.camel@dell>
	<20030619122925.GA542@hopper.phunnypharm.org>
	<1056041774.6045.7118.camel@stevek> 
	<20030619155611.GE542@hopper.phunnypharm.org>
Message-Id: <1056043863.9714.7133.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 10:32:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-19 at 08:56, Ben Collins wrote:
> On Thu, Jun 19, 2003 at 09:56:14AM -0700, Steve Kinneberg wrote:
> > I was hoping to avoid using macros for the bit fields.  I just thought
> > it would have been nice for users of csr1212 to be able to reference the
> > fields using struct notation.  In other words, code could simply do
> > icon_keyval->color_space to get the color space information rather than
> > (descriptor->data[3] >> 24) & 0x4.  I suppose, however, that the latter
> > could be stuffed into a macro as well.
> 
> Problem is that you would need to byteswap before using the bitfield
> notation. See selfid stuff, and even the tcpip headers themselves. The
> bytes have to be native ordered for the bitfield rep to work.

Yeah, and the parser did that.  But you've sold me on the macro method. 
The descriptor leaf structures will need to be removed and replaced with
appropriate macros.  I'll try to get to that later today or tomorrow.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




