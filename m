Subject: Re: OXFW 911 Dual IDE problem
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1093474942.10287.5.camel@localhost>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de>
	 <1093092764.7775.10.camel@localhost>  <1093115156.7714.69.camel@localhost>
	 <1093117594.7715.111.camel@localhost> <1093119176.7715.152.camel@localhost>
	 <1093474942.10287.5.camel@localhost>
Message-Id: <1093659871.2704.28.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 27 19:25:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Patric <pakar@imperialnet.org>
Cc: linux1394-devel@lists.sourceforge.net, Andreas Klauer <Andreas.Klauer@metamorpher.de>

On Wed, 2004-08-25 at 16:02, Patric wrote:
> Hi all,
> 
> Getting a bit tired of reading code, and trying to get a picture of it
> all... Maybe someone could take a look at the log and maybe direct me in
> a direction of what's going wrong...
> 
> To me atleast it seems like the configrom gets decoded as it should, but
> then only one device gets activated(?)...
> 
> Any ideas?

I've taken a quick look and I believe that the contents of the ConfigROM
are not being handled properly.  Handling of the SBP-2 related ConfigROM
entries is split between nodemgr.c and sbp.c.  Why is it split between
the two?  I don't know.  However, I can explain what is happening.

The ConfigROM dump posted by Adreas has a single unit directory that
contains information for both drives.  That unit directory has 2
Dependent Info (key id 0x14) which SBP-2 uses as the Logical Unit Number
field.  nodemgr calls sbp2_probe() once for each unit directory (in this
case only once).  sbp2_probe() eventually calls
sbp2_parse_unit_directory().  This function then goes through the
entries in the unit directory.  Because the Dependent Info fields are
Immediate types rather than directories, only the last one is actually
used.  Had the Dependent Info entries been directory types, nodemgr,
would have processed it as another unit directory, inheriting
information from the actual unit directory.

My personal opinion is that nodemgr should only parse enough of the unit
directory to match the unit directory with a driver and leave the rest
of the entries, including sub-directories, to the driver responsible for
understanding the contents of that unit directory.

I'm not sure how to solve this problem, as the current SBP-2 code
depends on a single "unit directory" for each logical unit.  That, and
I'm not that familiar with SBP-2 or its driver.

-- 
Steve Kinneberg




