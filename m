From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for preempt compiling not in yet (2.4)?
Message-ID: <20030619221927.GI542@hopper.phunnypharm.org>
References: <1056050956.4999.4.camel@paragon.slim> <200306192210.h5JMAInX008450@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200306192210.h5JMAInX008450@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 16:30:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> I guess the #include could be unconditional. I suggested
> #ifdef CONFIG_PREEMPT more for the reason of self-documentation.

Commited. Thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



