From: Ben Collins <bcollins@debian.org>
Subject: Re: public access to subversion down ?
Message-ID: <20030423154730.GQ354@phunnypharm.org>
References: <qwwptndxoem.fsf@decibel.fi.muni.cz>
Mime-Version: 1.0
In-Reply-To: <qwwptndxoem.fsf@decibel.fi.muni.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 09:07:58 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Konecny <pekon@informatics.muni.cz>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 23, 2003 at 04:46:09PM +0200, Petr Konecny wrote:
> Hi,
> 
> I have had trouble getting the latest and greatest revisions out of the
> repository in the last few days:
> 
> previously/checked/out/ieee1394 $ svn update
> svn: Connection refused
> svn: Can't connect to host 'svn.linux1394.org'
> 
> Cursory look at the strace log shows that it's trying to connect to
> 65.207.35.130:3690
> 
> Telnet to the this port gets refused connection. Am I the only one
> having trouble with this ?

I had taken svnserve down for a 1 minute maint. Forgot to start it back
up. My mistake. It's back up now.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



