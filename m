Subject: Re: Fwd: Re: IP over 1394b
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040617141648.GI29121@phunnypharm.org>
References: <20040617142820.40613.qmail@web20128.mail.yahoo.com>
	 <20040617141648.GI29121@phunnypharm.org>
Message-Id: <1087485787.2692.2.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 08:24:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Jayateerth Fouzdar <fjayateerth@yahoo.com>, linux1394-devel@lists.sourceforge.net

On Thu, 2004-06-17 at 07:16, Ben Collins wrote:
> On Thu, Jun 17, 2004 at 07:28:20AM -0700, Jayateerth Fouzdar wrote:
> > Hi Steve,
> > 
> > Thanks for your valuable suggestion.
> > When i tried to recompile the linux 2.6.3 kernel with
> > new version of drivers  (Linux1394 SVN Repository,
> > Revision 1227 ), there were around 4to5 warnings while
> > building the modules..like
> > "In function 'hpsb_alloc_host' 
> > Warning implicit declaration of function
> > 'bitmap_zero'"
> 
> I didn't say use those drivers, I said use that kernel with the drivers
> included with it. The newer drivers make use of things only found in
> newer kernels. You'll need to really try the 2.6.7 kernel.

My bad.  I had suggested using the latest trunk with his 2.6.3 kernel. 
I wasn't aware that internal kernel API had changed that much.

-- 
Steve Kinneberg




