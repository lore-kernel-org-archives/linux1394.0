Subject: Re: sbp2 isue in config-rom branch
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <Pine.LNX.4.44.0401232128091.3103-100000@c-12-118.fx.ro>
References: <Pine.LNX.4.44.0401232128091.3103-100000@c-12-118.fx.ro>
Message-Id: <1074889527.6604.161.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 01:56:58 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ivanm@fx.ro
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-01-23 at 11:36, Ivan Milicin wrote:
> On Fri, 23 Jan 2004, Steve Kinneberg wrote:
> > I finally got your first message. :)  To answer your question about
> > whether sbp2 and eth1394 protocols can co-exist on a 1394 bus, the
> > answer is they should.  If they don't then there is a bug in the code. 
> > eth1394 may have some problems with communicating immediately after a
> > bus reset.  That problem should eventually clear up when the IP layer
> > sends out an ARP request.
> I've tested a little this new version (with the csr check commented out) 
> and it seems that it behaves better than the previous in eth1394 and sbp2
> co-habitation and responds well to BUSRESET stress. I saw a lot
> of changes in nodemgr in the last version and I think that helped.

I'm glad to hear it.  I was a bit nervous about the nodemgr changes as
they hadn't been heavily tested yet, particularly the sbp2 related
changes.

Thanks,
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





