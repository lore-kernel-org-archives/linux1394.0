From: Ben Collins <bcollins@debian.org>
Subject: Re: debugging IEEE1394
Message-ID: <20021016161014.GS5613@phunnypharm.org>
References: <3DA94CE9.3020409@mobileye.com> <20021013210535.GB1002@phunnypharm.org> <3DAD6F5E.9000209@mobileye.com> <20021016135719.GQ5613@phunnypharm.org> <3DAD8E2A.3060208@mobileye.com>
Mime-Version: 1.0
In-Reply-To: <3DAD8E2A.3060208@mobileye.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 16 09:11:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eyal Bagon <eyal@mobileye.com>
Cc: linux1394-devel@lists.sourceforge.net

>     Nodes connected : 2
>     Nodes active    : 2

Check /var/log/messages. Seems you have an active node that isn't probed
for some reason. I suspect this is what is causing you problems.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



