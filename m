From: Ben Collins <bcollins@debian.org>
Subject: Re: Dynamic ConfigROM, new algorithm
Message-ID: <20030618181623.GQ542@hopper.phunnypharm.org>
References: <200306171023.51024.fgretief@sun.ac.za> <1055898934.6045.6984.camel@stevek> <200306181957.29545.fgretief@sun.ac.za> <1055960208.6045.7048.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1055960208.6045.7048.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 12:25:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Jun 18, 2003 at 11:16:48AM -0700, Steve Kinneberg wrote:
> On Wed, 2003-06-18 at 10:57, Francois Retief wrote:
> > I have a bit of difficulty with keeping my SVN repo. up to date.  The svn 
> > client Ben supplies, does not work on my machines. Something about 
> 
> I have a similar problem with Ben's clients (no offense), it has
> something to do with glibc versions I think.  If you're running RedHat
> 7.x or 8.0 try the RPMs on subversion.tigris.org.  They work great. 
> There's also packages there for other popular distributions as well.

Yeah, even though they are static clients, they still dynamically load
NSS modules for hostname lookups. Since glibc's NSS modules change API
with every major version (2.0, 2.1, 2.2, 2.3, ...) you need to have the
same glibc as I compiled with (makes static almost pointless), which was
2.3.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



