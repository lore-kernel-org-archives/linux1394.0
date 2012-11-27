Message-ID: <1354051584.2444.31.camel@thor>
Subject: debugfs support
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 27 Nov 2012 16:26:24 -0500
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

At some point before too long, I need to move a bunch of
debugging/profiling junk in fwserial out of the tty procfs and into
debugfs. Although I could just do that for fwserial, I thought it might
be appropriate to do some of the initial setup in the core so that other
drivers could expose debugfs files, if desired. If that's ok, I'll
followup with an RFC series.

I'm also willing to do a little bit of extra work to expose some base
firewire stats/errors.

Regards,
Peter Hurley




