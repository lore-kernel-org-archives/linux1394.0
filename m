Message-ID: <45563E5D.7030707@s5r6.in-berlin.de>
Date: Sat, 11 Nov 2006 22:19:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
References: <4551ECE4.2050003@s5r6.in-berlin.de>	<1163048592.7847.16.camel@pisces.mit.edu>	<200611092127.25974.dan@dennedy.org>	<tkrat.fe6766440b4428cf@s5r6.in-berlin.de>	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
	<20061111141533.78f0bf5a.billfink@mindspring.com>
In-Reply-To: <20061111141533.78f0bf5a.billfink@mindspring.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Damien Douxchamps <damien@douxchamps.net>, libdc1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Bill Fink wrote:
> What about xine (and presumably other video apps) that use dv1394
> to view live DV streams?  I use this capability to watch TV on my
> system using a Sony S-Video/DV media converter.

Does xine have an integrated adapter to dv1394 or are you just using
/dev/dv1394/n as stdin? In the latter case, you could do basically the
same using a pipe of dvgrab to xine. Or that's what I read. The latest
version is dvgrab2 from April 2005 which uses libiec61883 and raw1394. I
don't have own experience with that, so please comment on how practical
that is.

(We are certainly offtopic on libdc1394-devel now, sorry.)
-- 
Stefan Richter
-=====-=-==- =-== -=-==
http://arcgraph.de/sr/



