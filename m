Date: Wed, 25 Apr 2007 13:09:11 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: regression in repeater support
Message-ID: <20070425110911.GA23294@ingate.macqel.be>
References: <20070424140906.GA23134@ingate.macqel.be>
	<20070425084130.GA18188@ingate.macqel.be>
Mime-Version: 1.0
In-Reply-To: <20070425084130.GA18188@ingate.macqel.be>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I must add that it is already broken with OpenSuse 10.2 (linux-2.6.18.2-34),
but worked with Suse 9.0 (linux-2.4.21, the old 2.4 kernel I mentioned below)

Philippe

On Wed, Apr 25, 2007 at 10:41:30AM +0200, Philippe De Muyter wrote:
> I must add that I now also tested with an old 2.4 kernel, and coriander
> works with that.  So this is really a regression, hence the new subject.
> 
> Any suggestion ?
> 
> Philippe
> 
> I wrote:
> > Hi all,
> > 
> > I try to use a `Glass Optical Fiber Repeater 800' from Unibrain between
> > my ptgrey camera and my linux computer.  Without the repeater, everything
> > works fine, but with it the programs don't ever start !
> > 
> > I try e.g. coriander, or dc1394_reset_bus, but they both get blocked, and
> > are not killable.  They die however if I unplug the firewire cable from the
> > computer port.
> > 
> > When they are blocked, `ps' shows `raw1394_read' as WCHAN.
> > 
> > This is with the latest (svn/cvs) versions of the ieee1394 drivers,
> > libraw1394, libdc1394 and coriander.
> > 
> > The hardware works, as a colleague of mine has shown with ptgrey's flycap
> > running on ms-windows :(
> > 
> > Any suggestion ?
> > 
> > Philippe
> -- 
> Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
> Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077
> 
> -------------------------------------------------------------------------
> This SF.net email is sponsored by DB2 Express
> Download DB2 Express C - the FREE version of DB2 express and take
> control of your XML. No limits. Just data. Click to get it now.
> http://sourceforge.net/powerbar/db2/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077



