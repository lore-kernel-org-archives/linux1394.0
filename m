Subject: Re: Some VIA based OHCI adapters return bogus max_packet
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040302030030.GO1078@phunnypharm.org>
References: <200403012239.i21Mdt0f030168@einhorn.in-berlin.de>
	 <1078192976.4681.3.camel@dell.kberg.us>
	 <20040302030030.GO1078@phunnypharm.org>
Message-Id: <1078197571.4681.10.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 19:33:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2004-03-01 at 19:00, Ben Collins wrote:
> > +        /* Serial EEPROM Sanity check. */
> > +        if ((ohci->max_packet_size < 512) ||
> > +           (ohci->max_packet_size > 4096)) {
> 
> I wouldn't do the 4096 thing. It wont be too much longer before we see
> S1600, and I don't want things to crap out like this. Someone who can
> support 8192 should not get dropped to 512 :)

There's a table in 1394b that indicates that the max async packet size
is 4096 bytes for S800-S3200 (table 16-3 I believe).  Also, this patch
attempts to handle those bug reports where the max_rec is 65536.

> 
> If anything, just check for < 512 here. The core stack wont do anything
> greater than what the sspd will allow anyway.
-- 
Steve Kinneberg




