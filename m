Subject: Re: [SVN-Commits] rev 950 - branches/config-rom-2.4
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030607000646.GN18933@phunnypharm.org>
References: <E19OQBN-0002d0-00@bristol.phunnypharm.org>
	 <20030607000646.GN18933@phunnypharm.org>
Message-Id: <1054950781.6232.14.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 19:00:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-06-06 at 17:06, Ben Collins wrote:
> > +struct csr1212_text_descriptor_leaf {
> > +	unsigned width		:4;
> > +	unsigned character_set	:12;
> > +	unsigned language	:16;
> > +	char string[0];
> > +};
>  
> > +struct csr1212_icon_descriptor_leaf {
> > +	unsigned reserved1	:8;
> > +	unsigned version	:24;
> > +	unsigned palette_depth	:2;
> > +	unsigned reserved2	:2;
> > +	unsigned color_space	:4;
> > +	unsigned reserved3	:8;
> > +	unsigned language	:16;
> >  	u16 horizontal_scan;
> >  	u16 vertical_scan;
> > -	void *palette;
> > -	void *pixels;
> > -}  __attibute__(packed);
> > +	quadlet_t image_data[0];  /* palette and pixels */
> > +};
> 
> Oooh...someone needs to make sure we get some endian handling for these
> (see the selfid struct).

Yeah, I know.  I wanted to get the basic data structures and some code
in place before uglifying it with lots of conditional compile
directives.  The 2 structures you picked out above may only get used in
the internal representation of the Config ROM stuff in which case, I may
change the bit fields to normal unsigned types later.  They may even
become just a quadlet array and do the bit field manipulation stuff
manually in code, kinda like how some of Francois's code works.






