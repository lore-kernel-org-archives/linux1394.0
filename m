Subject: RE: PATCH: Enhanced IRM capabilities
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKAEDADFAA.mattp@lsil.com>
References: <LCEIIHMNDMMNBIKJGOEKAEDADFAA.mattp@lsil.com>
Message-Id: <1037755950.5306.356.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 19 17:34:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-19 at 16:46, Matt Pujol wrote:
> Hi Steve,
> 
> A suggestion for a more complete 1394a solution would be make sure the local
> node is closer to the natural root of the bus before issuing a bus reset.
> Rather than just considering the current root, take a look at the other
> IRM-capable nodes on the bus.  It's very possible that an equally
> appropriate node closer to the natural root than the local node.

Good point, I'll keep it in mind when I can put more serious effort into
the code.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




