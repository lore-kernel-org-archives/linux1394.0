From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then hard freeze ( lockup on CPU0)
Message-ID: <20030417120040.GB2528@phunnypharm.org>
References: <1050514375.589.1843.camel@stevek> <20030417003031.2b603167.philippe.gramoulle@mmania.com> <1050536111.1899.2246.camel@stevek> <20030417015209.1da13235.philippe.gramoulle@mmania.com> <1050541342.1903.2387.camel@stevek> <1050541758.1899.2394.camel@stevek> <20030417033206.14a82a15.philippe.gramoulle@mmania.com> <1050544059.13844.8.camel@localhost.localdomain> <1050545614.13844.23.camel@localhost.localdomain> <20030417102113.771073ef.philippe.gramoulle@mmania.com>
Mime-Version: 1.0
In-Reply-To: <20030417102113.771073ef.philippe.gramoulle@mmania.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 05:10:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe Gramoull? <philippe.gramoulle@mmania.com>
Cc: Steve Kinneberg <kberg@pobox.com>, Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394 <linux1394-devel@lists.sourceforge.net>

On Thu, Apr 17, 2003 at 10:21:13AM +0200, Philippe Gramoull? wrote:
> 
> Hi Steve
> 
> Yes ! it works now with your pach applied ;o)
> (it doesn't with a plain r868 SVN checkout)

My fix isn't supposed to handle your reset problems, it's supposed to
handle the crash.

Glad Steve's patch fixed that for you though. Maybe we'll get a proper
patch in the repo soon now.

> But i still have the "bad: atomic while scheduling!" message when i rmmod the ohci1394 module
> ( SVN version on r868 )

I'm not even worried about this right yet, but it's next on my todo.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



