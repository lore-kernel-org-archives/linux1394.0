Message-ID: <4308636A.4030103@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: connecting two linux boxes with firewire
References: <17160.11321.601780.451363@cargo.ozlabs.ibm.com> <4308440D.1030901@s5r6.in-berlin.de>
In-Reply-To: <4308440D.1030901@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 21 04:21:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Paul Mackerras <paulus@samba.org>

I wrote:
> A missing ack is a lowlevel problem.

PS: I can't see anything what software might do about it, other than 
retrying a few times. But retries won't help since you got a never 
ending loop already.

> It's a bit strange that the G4 and G5 work separately with a
> FireWire harddisk though. What if you connect G4--harddisk--G5?

Even G4--G5--harddisk or G5--G4--harddisk may make a difference.
Is the harddisk a 1394a device (i.e. not 1394b)?
-- 
Stefan Richter
-=====-=-=-= =--- =-=-=
http://arcgraph.de/sr/



