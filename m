Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
	<3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
	<20021026152431.A16615@morpheus>
	<m3wuo4dn18.fsf@localhost.localdomain>
	<1035766091.10555.10.camel@kino.dennedy.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <1035766091.10555.10.camel@kino.dennedy.org>
Message-ID: <m3k7k28yce.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 05:54:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>, Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy <dan@dennedy.org> writes:

> On Sun, 2002-10-27 at 08:33, Kristian Hogsberg wrote:
> > 
> > If you want to do a clean break, I think we should kill off completely
> > at least video1394 and possibly also dv1394, if you can provide
> > similar functionality in rawiso.  I've been maintaining video1394 on
> > and off, and I don't know of any applications using it, so it's a pain
> > to work with, because you can't really test your changes.
> 
> Public, known applications using video1394 are:
> libdc1394
> dvconnect (in libdv and dvbackup)
> Kino (for DV tranmission)
> maybe dvts
> 
> I plan to port the top 3 above to use rawiso. I am even willing to say,
> at a certain version of each, that they no longer support kernel 2.4 and
> video1394, and kernel 2.6/3.0 (will be based on rawiso) and libraw1349
> v? are required. All of the above projects have reached a fair level of
> maturity and usefulness that coincides well with the kernel 2.4 series.
> The dawn of rawiso and kernel 2.6/3.0 are the dawn of a new generation
> in the applications as well.

Sounds like a good plan.  So, we keep the ohci-specific stuff in the
2.4 branch, and remove it in the 2.5 branch.

Kristian




