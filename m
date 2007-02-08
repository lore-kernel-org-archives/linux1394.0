Message-ID: <45CB9102.40202@s5r6.in-berlin.de>
Date: Thu, 08 Feb 2007 22:07:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 recv minimal example ?
References: <20070206173832254.00000003272@rodal>
In-Reply-To: <20070206173832254.00000003272@rodal>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nicolas Turro <Nicolas.Turro@inrialpes.fr>
Cc: David Moore <dcm@MIT.EDU>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Nicolas Turro wrote:
> I performed more extensive tests today (with longer acquisition
> sessions, reboots, rmod/modprobes, 2 different boards and 2
> different cameras on the same PC), and sofar, my bug has not
> reappeared !!!
[...]

I will take care that the -stable kernel maintainers get the swiotlb
part of the fix for linux-2.6.20.1, as it is also important for raw1394
and for a variety of other unrelated drivers.

What's your opinion; should I send them the video1394 part too? I'm
hesitant because of the potential performance drawback for users of
32bit architectures.
-- 
Stefan Richter
-=====-=-=== --=- -=---
http://arcgraph.de/sr/



