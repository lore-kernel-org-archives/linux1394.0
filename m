Subject: libiec61883 revised CMP
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1102303719.2401.16.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  5 19:35:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I checked in my revised connection management procedures. Prepare to be
overwhelmed if you look at the details :-). There are a lot of states,
conditions, and error handling in this high level routine,
iec61883_cmp_connect(), which I tried to automate as much as possible.

You will notice that I exposed a bunch of new, small routines. They are
intended to be lower level functions that just manipulate the plug
registers constrained to certain CMP cases, since we do not expose the
plug API. The idea is that if the automagic of iec61883_cmp_connect() is
not desirable in a certain situation, one can put together their own
procedure using the bandwidth_modify, channel_modify, and these new
routines. 

Finally, I removed iec61883_cmp_make_p2p() from the public header, but I
left the code in there for a little while so you can compare new
behaviour against old while you adapt to this new function. Let me know
how well it works.

+-DRD-+





