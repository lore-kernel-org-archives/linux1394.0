Message-Id: <200401111506.i0BF6Gm7000443@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: SBP-2 device stopped working after 2.6.0-test1
In-Reply-To: <20040110203652.GH31486@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 11 07:07:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>> Kernel newer than 2.6.0-test1 can no longer logging to the CD-RW drive.
>> Any ideas where to look for the origin of this problem? nodemgr stuff?
>> I'll keep digging myself but any help would really be appreciated!
> 
> Try the 2.6.1-pre's, or use our trunk code with 2.6.0.

I am currently testing 2.6.0 with ieee1394-1091. I see basically
the same as Jurgen. The sbp2 driver has severe difficulties to
reconnect/ to re-login into devices after bus resets.

I have an Oxford 911 based 3.5" hdd, a TI based 2.5" hdd, and an
LSI based cdrw. The 911 bridge is most problematic, nearly all
bus resets break the connection. The other two devices looked
unaffected first, but then there was the same problem with them
on rare occasions.
-- 
Stefan Richter
-=====-=-=-- ---= -=-==
http://arcgraph.de/sr/




