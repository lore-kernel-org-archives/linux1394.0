Subject: Re: OXFW 911 Dual IDE problem
From: Patric <pakar@imperialnet.org>
In-Reply-To: <1093659871.2704.28.camel@dell>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de>
	 <1093092764.7775.10.camel@localhost>  <1093115156.7714.69.camel@localhost>
	 <1093117594.7715.111.camel@localhost> <1093119176.7715.152.camel@localhost>
	 <1093474942.10287.5.camel@localhost>  <1093659871.2704.28.camel@dell>
Message-Id: <1093712987.7616.18.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 28 08:07:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> 
> I've taken a quick look and I believe that the contents of the ConfigROM
> are not being handled properly.  Handling of the SBP-2 related ConfigROM
> entries is split between nodemgr.c and sbp.c.  Why is it split between
> the two?  I don't know.  However, I can explain what is happening.
> 
> The ConfigROM dump posted by Adreas has a single unit directory that
> contains information for both drives.  That unit directory has 2
> Dependent Info (key id 0x14) which SBP-2 uses as the Logical Unit Number
> field.  nodemgr calls sbp2_probe() once for each unit directory (in this
> case only once).  sbp2_probe() eventually calls
> sbp2_parse_unit_directory().  This function then goes through the
> entries in the unit directory.  Because the Dependent Info fields are
> Immediate types rather than directories, only the last one is actually
> used.  Had the Dependent Info entries been directory types, nodemgr,
> would have processed it as another unit directory, inheriting
> information from the actual unit directory.
> 
> My personal opinion is that nodemgr should only parse enough of the unit
> directory to match the unit directory with a driver and leave the rest
> of the entries, including sub-directories, to the driver responsible for
> understanding the contents of that unit directory.
> 
> I'm not sure how to solve this problem, as the current SBP-2 code
> depends on a single "unit directory" for each logical unit.  That, and
> I'm not that familiar with SBP-2 or its driver.


Hi and thanks for taking a look.

I agree that the SBP-2 driver should take care of the directory and
handle everything in it, and i also think that this is what is supposed
to happend (correct me if i'm wrong?).

What i have been doing is debugging the code and see where it
"missbehaves" and then comparing the code with the sbp2 driver from the
2.6.2 kernel. And what i have been seeing is that the sbp2 driver is the
one that failes to parse and detect the drives.

(see my reply on Stefan's mail for more info)

/Patric





