Subject: Re: csr1212 integration
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030703124750.GV501@phunnypharm.org>
References: <1057195454.9714.8065.camel@stevek> 
	<20030703124750.GV501@phunnypharm.org>
Message-Id: <1057247907.9714.8068.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 08:59:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-07-03 at 05:47, Ben Collins wrote:
> > The easiest solution is to make allocation of the 1394 space to be on a
> > per host basis.  The downside to that solution is that all the highlevel
> > drivers will then need to allocate their address spaces during
> > add_host() for each host rather than once for all hosts at module
> > install.
> 
> This is acceptable to me. Give me the weekend, and I'll have the change
> ready for you.

Great.  I'll be looking for it next week then.  Thanks.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




