Subject: Re: buses without isochronous manager
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <1076101512.6592.595.camel@stevek.sncorp.intranet.com>
References: <1076098671.2084.5.camel@localhost>
	 <1076101512.6592.595.camel@stevek.sncorp.intranet.com>
Message-Id: <1076103064.2090.17.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  6 13:47:22 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-02-06 at 22:05, Steve Kinneberg wrote:
> On Fri, 2004-02-06 at 12:17, Bernard Leach wrote:
> > Hi all,
> > 
> > I had thought I'd already posted this so sorry if its a dupe.
> > 
> > On buses without an isochronous manager the 2.4.24 the node manager
> 
> If no other devices are isochronous resource manager (IRM) capable, then
> the Linux box will by default be the IRM because it is IRM capable. 
> host->irm_id should never be 63.  Are you having a problem where
> host->irm_id is 63 at that point in the code?  If so, could you describe
> the problem that you are having?

Except that in this case the Linux box itself isn't isochronous capable
and so doesn't end up being irm.

The environment is the iPod port of uClinux and the 1394 hardware isn't
isochronous capable.  I'm not sure if this means it isn't IRM capable
also but its not setting the contend flag on the self-id.

cheers,
bern.




