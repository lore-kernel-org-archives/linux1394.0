Subject: RE: PATCH: Enhanced IRM capabilities
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1037755950.5306.356.camel@stevek>
References: <LCEIIHMNDMMNBIKJGOEKAEDADFAA.mattp@lsil.com> 
	<1037755950.5306.356.camel@stevek>
Message-Id: <1037826718.5306.443.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 13:14:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-19 at 17:32, Steve Kinneberg wrote:
> On Tue, 2002-11-19 at 16:46, Matt Pujol wrote:
> > Hi Steve,
> > 
> > A suggestion for a more complete 1394a solution would be make sure the local
> > node is closer to the natural root of the bus before issuing a bus reset.
> > Rather than just considering the current root, take a look at the other
> > IRM-capable nodes on the bus.  It's very possible that an equally
> > appropriate node closer to the natural root than the local node.
> 
> Good point, I'll keep it in mind when I can put more serious effort into
> the code.

After looking over the spec. again, it clearly states that "[...] a
contender that additionally complies with the requirements of 8.4.2.6A,
shall set its own force_root variable TRUE and initiate a bus reset
[...]".

After thinking about this a little more, I think it would be a bit of a
complicated mess to search out the node nearest to the current root node
that is enhanced IRM capable (the contender bit is not sufficient). 
Something that I think may be an acceptable solution would be to have a
short variable delay between detecting that the current node is less
capable and doing the bus reset.  The amount of delay would be relative
to the number of hops between the current root node and ourselves.  This
would give other enhanced IRM capable nodes that are closer to the
current root a better chance of becoming the root node and IRM.  Other
ideas or thoughts are welcome.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




