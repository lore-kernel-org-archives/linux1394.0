From: Ben Collins <bcollins@debian.org>
Subject: Re: IP over 1394b
Message-ID: <20040617141908.GJ29121@phunnypharm.org>
References: <20040616144004.15443.qmail@web20125.mail.yahoo.com> <1087400613.2637.20.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1087400613.2637.20.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 07:43:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Jayateerth Fouzdar <fjayateerth@yahoo.com>, linux1394-devel@lists.sourceforge.net

> Also, there is a known problem with eth1394 and 1394b chipsets.  I don't
> have a 1394b card myself, so I'm waiting to hear back from Sreehari on a
> test hack I sent him.  If it works for him, I'll put a cleaned up
> variation in Subversion.

Interesting. My tests with eth1394 were between my ultrasparc with a
1394b card, and a G5 MacOSX box and it's 1394b....or maybe it wasn't,
and I am just remembering wrong. Fact is, I do have this setup, so I can
test aswell.

Oh, I do remember having to make my ultrasparc's MTU around 1014 or less
or else I got those damn "crossing page boundary" problems.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



