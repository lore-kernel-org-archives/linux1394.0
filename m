From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030619155611.GE542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org> <1055961041.6044.7069.camel@stevek> <20030619025352.GZ542@hopper.phunnypharm.org> <1055997099.1363.110.camel@dell> <20030619122925.GA542@hopper.phunnypharm.org> <1056041774.6045.7118.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056041774.6045.7118.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 10:06:19 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Jun 19, 2003 at 09:56:14AM -0700, Steve Kinneberg wrote:
> On Thu, 2003-06-19 at 05:29, Ben Collins wrote:
> > On Wed, Jun 18, 2003 at 09:31:39PM -0700, Steve Kinneberg wrote:
> > > Try the attached test program on a little endian machine.  I do believe
> > > that the bitswapping in the bit fields is necessary.  The last line
> > > printed out in the test program is the correct value as for placement in
> > > the config rom.  The top 2 lines should be correct when run on a big
> > > endian machine.
> > 
> > Look at nodemgr.h, and see how it handles the key/value and id/type
> > stuff. It doesn't swap bits at all, and we know that implementation
> > works.
> 
> I was hoping to avoid using macros for the bit fields.  I just thought
> it would have been nice for users of csr1212 to be able to reference the
> fields using struct notation.  In other words, code could simply do
> icon_keyval->color_space to get the color space information rather than
> (descriptor->data[3] >> 24) & 0x4.  I suppose, however, that the latter
> could be stuffed into a macro as well.

Problem is that you would need to byteswap before using the bitfield
notation. See selfid stuff, and even the tcpip headers themselves. The
bytes have to be native ordered for the bitfield rep to work.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



