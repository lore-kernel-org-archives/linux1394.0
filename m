Subject: Re: buses without isochronous manager
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1076103064.2090.17.camel@localhost>
References: <1076098671.2084.5.camel@localhost>
	 <1076101512.6592.595.camel@stevek.sncorp.intranet.com>
	 <1076103064.2090.17.camel@localhost>
Message-Id: <1076106442.6592.625.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  7 03:05:48 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernard Leach <leachbj@bouncycastle.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-02-06 at 13:31, Bernard Leach wrote:
> On Fri, 2004-02-06 at 22:05, Steve Kinneberg wrote:
> > On Fri, 2004-02-06 at 12:17, Bernard Leach wrote:
> > > Hi all,
> > > 
> > > I had thought I'd already posted this so sorry if its a dupe.
> > > 
> > > On buses without an isochronous manager the 2.4.24 the node manager
> > 
> > If no other devices are isochronous resource manager (IRM) capable, then
> > the Linux box will by default be the IRM because it is IRM capable. 
> > host->irm_id should never be 63.  Are you having a problem where
> > host->irm_id is 63 at that point in the code?  If so, could you describe
> > the problem that you are having?
> 
> Except that in this case the Linux box itself isn't isochronous capable
> and so doesn't end up being irm.
> 
> The environment is the iPod port of uClinux and the 1394 hardware isn't
> isochronous capable.  I'm not sure if this means it isn't IRM capable
> also but its not setting the contend flag on the self-id.

IIRC, the chip set in the iPod isn't event cycle master capable, much
less isochronous capable.  Given that it is a requirement for IRM
capable nodes to be isochronous capable as well, I believe the proper
thing in the Linux 1394 stack would be to completely disable all IRM
relevant operations based on the the chip set capability rather than
just skip over some of the IRM stuff because host->irm_id is -1.

I suppose it is likely that future embedded systems may use chips
similar to what's used in the iPod, so consideration should be taken for
disabling the IRM based on chip set capabilities.  It shouldn't be too
hard to implement.  Regardless, it's a pretty safe bet that the 2.4 code
will not officially have that ability.


> 
> cheers,
> bern.
> 
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by EclipseCon 2004
> Premiere Conference on Open Tools Development and Integration
> See the breadth of Eclipse activity. February 3-5 in Anaheim, CA.
> http://www.eclipsecon.org/osdn
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





