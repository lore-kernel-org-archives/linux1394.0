From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: ieee1394diag compilation failure
Message-ID: <20021023172345.A10442@morpheus>
References: <1035385390.3db6ba2eec1a7@imap.ru.ac.za> <20021023152121.GW536@phunnypharm.org> <1035396346.3101.77.camel@kino.dennedy.org> <20021023182459.GC536@phunnypharm.org> <1035397873.3644.1.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035397873.3644.1.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Oct 23, 2002 at 02:31:13PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 14:25:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Ahh, yes, now I was thinking that a libraw1394 branch was missing, and
> it is the rawiso branch, not the weihs branch. Should I setup a rawiso
> branch?

Fine with me... Just apply the patch in the rawiso branch of ieee1394
(it may need minor adjustment to apply). 

Put that in a rawiso branch of libraw1394 and remove the patch from ieee1394.

Regards,
Dan



