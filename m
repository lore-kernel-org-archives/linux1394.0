Subject: Re: public access to subversion down ?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030423154730.GQ354@phunnypharm.org>
References: <qwwptndxoem.fsf@decibel.fi.muni.cz> 
	<20030423154730.GQ354@phunnypharm.org>
Message-Id: <1051202669.1903.2778.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 09:45:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Petr Konecny <pekon@informatics.muni.cz>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

When doing svn up, I get:

svn: Malformed network data
svn: Malformed network data

I get the same when doing svn co svn://svn.linux1394.org....

Also, viewcvs appears to be down as well.


On Wed, 2003-04-23 at 08:47, Ben Collins wrote:
> On Wed, Apr 23, 2003 at 04:46:09PM +0200, Petr Konecny wrote:
> > Hi,
> > 
> > I have had trouble getting the latest and greatest revisions out of the
> > repository in the last few days:
> > 
> > previously/checked/out/ieee1394 $ svn update
> > svn: Connection refused
> > svn: Can't connect to host 'svn.linux1394.org'
> > 
> > Cursory look at the strace log shows that it's trying to connect to
> > 65.207.35.130:3690
> > 
> > Telnet to the this port gets refused connection. Am I the only one
> > having trouble with this ?
> 
> I had taken svnserve down for a 1 minute maint. Forgot to start it back
> up. My mistake. It's back up now.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




