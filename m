Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1056076656.1363.170.camel@dell>
References: <20030618041934.GM542@hopper.phunnypharm.org>
	<1055961041.6044.7069.camel@stevek>
	<20030619025352.GZ542@hopper.phunnypharm.org>
	<1055997099.1363.110.camel@dell>
	<20030619122925.GA542@hopper.phunnypharm.org>
	<1056041774.6045.7118.camel@stevek>
	<20030619155611.GE542@hopper.phunnypharm.org>
	<1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	<20030620001544.GM542@hopper.phunnypharm.org> 
	<1056076656.1363.170.camel@dell>
Message-Id: <1056588082.9714.7707.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 25 17:42:16 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: Ben Collins <bcollins@debian.org>, Francois Retief <fgretief@sun.ac.za>

On Thu, 2003-06-19 at 19:37, Steve Kinneberg wrote:
> On Thu, 2003-06-19 at 17:15, Ben Collins wrote:
> > 
> > Could the parser be redesigned so that the bus_read() call back takes an
> > address for the csr space? If the 1k csr block is already read (which
> > may be the case for things other than nodemgr), then the callback will
> > just return quads from a pre-read buffer.
> 
> I suppose that the parse function could be broken up where the code that
> actually converts a chunk of bytes to a keyval is in a separate
> function.  The nodemgr would then become responsible for building the
> keyval tree however, since it will be in control of when and what to
> read from the bus.

Ok.  I've just completed changing the parser so that it works in an
incremental, on-demand manner.  It'll also take advantage of block reads
for devices that support 64 byte and 1K block reads per IEEE 1212-2001. 
For devices that claim to support the block reads but in reality, do
not, the parser falls back to single quadlet read requests.

It is setup so that the nodemgr (or other bus code) does not need to
manually control nor build the keyval tree as a ConfigROM is being
parsed.  There is a small inline function that check the status of a
keyval and reads the real data when needed, other wise it just returns
the keyval unchanged as it already has the correct data.  A macro has
also been provided to aid tree traversal by encapsulating a for()
statement that can be used in nodemgr (or other code that parses a
ConfigROM) when decoding keyvals in a directory.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




