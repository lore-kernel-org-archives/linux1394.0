Message-Id: <200305161037.h4GAbqaQ016607@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Any long term heavy 1394 usage info?
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGELBCBAB.mknecht@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 16 03:39:03 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On 15 May, Mark Knecht wrote:
>    I'm setting up a new email server under Gentoo and have 1394 in the box.
> It dawned on me that I don't think I've seen anyone report that they're
> using 1394 drives for any sort of long term, heavy traffic databases.

I had a numeric application continuously running for more than a
week --- maybe two weeks --- where three computing processes
loaded and stored large files on a SBP-2 disk (Oxsemi 911 based
3.5" enclosure). This worked flawless, though I avoided
hotplugging of other devices during this time because nodemgr was
still unstable then.

I think Oracle and Dell use IEEE 1394 storage under Linux for
applikations with availability requirements (and cost restrictions).
-- 
Stefan Richter
-=====-=--== -=-= =----
http://arcgraph.de/sr/




