From: Ben Collins <bcollins@debian.org>
Subject: Re: hang on everything past 2.4.20
Message-ID: <20040303220753.GI1078@phunnypharm.org>
References: <1078176495.1943.6.camel@eclerk.csail.mit.edu> <20040301221514.GJ1078@phunnypharm.org> <1078182615.1644.17.camel@eclerk.csail.mit.edu> <20040301232426.GM1078@phunnypharm.org> <1078351274.1656.13.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
In-Reply-To: <1078351274.1656.13.camel@eclerk.csail.mit.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 14:30:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

> This rev was: "merge the rawiso implementation from trunk ohci1394.c". 
> I'm poking through the code now to see what I can see, but I'm not
> nearly as familiar with it as all of you are.  Any suggestions for where
> to start are welcome.

Ok, what if you get the latest in the 2.4 branch and comment out the
line in ohci1394.c that looks like this:

       .isoctl =               ohci_isoctl,

Do things work then?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



