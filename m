From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 goes down a lot
Message-ID: <20030206164519.GE523@phunnypharm.org>
References: <F467qzdqWZ5xIK8Vs4z00011c48@hotmail.com> <20030206072628.GD523@phunnypharm.org> <3E423D5F.3AEFB24F@emt.iis.fhg.de>
Mime-Version: 1.0
In-Reply-To: <3E423D5F.3AEFB24F@emt.iis.fhg.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 08:48:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joachim Deguara <dga@emt.iis.fhg.de>
Cc: Linux1394-devel@lists.sourceforge.net

On Thu, Feb 06, 2003 at 11:47:59AM +0100, Joachim Deguara wrote:
> I get the same problems when using the trunk driver.  I want to debug it
> but it seams like an odd thing to debug.  As I have noticed it goes down
> after a stretch of idleness (meaning an hour of no use and one has to
> take it down and bring back up again). Ben, how would you suggest to
> debug such a problem? Its no program thats crashing it, ...its nothing
> that crashes it.

I suggest network sniffing when it "goes down" to see what is going on
between them. When I wrote the driver, it seemed to have problems with
arp disappearing, and one side or the other would never reply or would
not accept a reply to refresh arp.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



