From: Philippe =?ISO-8859-15?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
 hard freeze ( lockup on CPU0)
Message-Id: <20030417142701.728cb0ae.philippe.gramoulle@mmania.com>
In-Reply-To: <20030417120040.GB2528@phunnypharm.org>
References: <1050514375.589.1843.camel@stevek>
	<20030417003031.2b603167.philippe.gramoulle@mmania.com>
	<1050536111.1899.2246.camel@stevek>
	<20030417015209.1da13235.philippe.gramoulle@mmania.com>
	<1050541342.1903.2387.camel@stevek>
	<1050541758.1899.2394.camel@stevek>
	<20030417033206.14a82a15.philippe.gramoulle@mmania.com>
	<1050544059.13844.8.camel@localhost.localdomain>
	<1050545614.13844.23.camel@localhost.localdomain>
	<20030417102113.771073ef.philippe.gramoulle@mmania.com>
	<20030417120040.GB2528@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 05:28:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kberg@pobox.com>, Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394 <linux1394-devel@lists.sourceforge.net>

Hello,

On Thu, 17 Apr 2003 08:00:40 -0400
Ben Collins <bcollins@debian.org> wrote:

  | On Thu, Apr 17, 2003 at 10:21:13AM +0200, Philippe Gramoull? wrote:
  | > 
  | > Hi Steve
  | > 
  | > Yes ! it works now with your pach applied ;o)
  | > (it doesn't with a plain r868 SVN checkout)
  | 
  | My fix isn't supposed to handle your reset problems, it's supposed to
  | handle the crash.

Yes, my bad. As for the fix, well, it didn't crash before, though. At least for me.

  | 
  | Glad Steve's patch fixed that for you though. Maybe we'll get a proper
  | patch in the repo soon now.

Great. Thx

  | 
  | > But i still have the "bad: atomic while scheduling!" message when i rmmod the ohci1394 module
  | > ( SVN version on r868 )
  | 
  | I'm not even worried about this right yet, but it's next on my todo.

Ok, perfect :)

Thanks,

Philippe



