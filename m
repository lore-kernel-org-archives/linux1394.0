From: Ivan Milicin <ivanm@fx.ro>
Reply-To: ivanm@fx.ro
Subject: Re: sbp2 isue in config-rom branch
In-Reply-To: <1074880375.6604.111.camel@stevek.sncorp.intranet.com>
Message-ID: <Pine.LNX.4.44.0401232128091.3103-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 26 10:04:50 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 23 Jan 2004, Steve Kinneberg wrote:
> I finally got your first message. :)  To answer your question about
> whether sbp2 and eth1394 protocols can co-exist on a 1394 bus, the
> answer is they should.  If they don't then there is a bug in the code. 
> eth1394 may have some problems with communicating immediately after a
> bus reset.  That problem should eventually clear up when the IP layer
> sends out an ARP request.
I've tested a little this new version (with the csr check commented out) 
and it seems that it behaves better than the previous in eth1394 and sbp2
co-habitation and responds well to BUSRESET stress. I saw a lot
of changes in nodemgr in the last version and I think that helped.

Regards,
Ivan




