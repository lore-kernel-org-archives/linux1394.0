From: Ben Collins <bcollins@debian.org>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
Message-ID: <20040302040205.GP1078@phunnypharm.org>
References: <200403012239.i21Mdt0f030168@einhorn.in-berlin.de> <1078192976.4681.3.camel@dell.kberg.us> <20040302030030.GO1078@phunnypharm.org> <1078197571.4681.10.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1078197571.4681.10.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 20:20:36 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, Mar 01, 2004 at 07:19:32PM -0800, Steve Kinneberg wrote:
> On Mon, 2004-03-01 at 19:00, Ben Collins wrote:
> > > +        /* Serial EEPROM Sanity check. */
> > > +        if ((ohci->max_packet_size < 512) ||
> > > +           (ohci->max_packet_size > 4096)) {
> > 
> > I wouldn't do the 4096 thing. It wont be too much longer before we see
> > S1600, and I don't want things to crap out like this. Someone who can
> > support 8192 should not get dropped to 512 :)
> 
> There's a table in 1394b that indicates that the max async packet size
> is 4096 bytes for S800-S3200 (table 16-3 I believe).  Also, this patch
> attempts to handle those bug reports where the max_rec is 65536.

Ah, you're right. So let's do your patch then.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



