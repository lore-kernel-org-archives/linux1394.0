Subject: Link fragmentation in eth1394 and other items
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1053367993.2156.3923.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 11:14:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

All,
I just committed support for link fragmentation for eth1394 into SVN.  I
also fixed a couple bugs to the core code that I came across in my
testing.

One bug is that find_next_zero() used in hpsb_get_tlabel() does not
automatically wrap around to bit zero if all the bits from the starting
point to the end are already set.

Another bug the I found is that the code involved with the packet
complete callback routine was not safe from the packet data being
freed.  The new link fragmentation code depends on this as does code in
sbp2.c.

(Hope I didn't screw anything up.)
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




