Subject: Re: CSR1212 Image generation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200307031050.45572.fgretief@sun.ac.za>
References: <200306301023.58702.fgretief@sun.ac.za>
	<1056995385.26642.7946.camel@stevek> <1057079641.6044.8042.camel@stevek> 
	<200307031050.45572.fgretief@sun.ac.za>
Message-Id: <1057282959.26642.8254.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 18:43:19 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-07-03 at 01:50, Francois Retief wrote:
> Hello Steve,
> 
> On Tuesday 01 July 2003 19:14, Steve Kinneberg wrote:
> > On Mon, 2003-06-30 at 10:49, Steve Kinneberg wrote:
> > > Francois,
> > > I'm in the process of redoing the generate and parse routines to deal
> > > with the Extended ROM functionality.  Something that I hadn't thought of
> > > until last week is that there may need to be multiple Extended ROMs.  An
> >
> > I've committed my changes.
> >
> > The generated image is in the linked list of struct
> > csr1212_csr_rom_cache's.
> 
> Thanks.  I will test it this week end. 

Great!  Be sure to grab SVN version 989 (or later) as I've just
committed a bunch of fixes to the new image generation code.  There may
also be some small interface changes as well.  

Thanks.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




