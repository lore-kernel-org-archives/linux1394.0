Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1221348310.3323.20.camel@pisces.mit.edu>
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<1221348310.3323.20.camel@pisces.mit.edu>
Date: Sat, 13 Sep 2008 16:30:11 -0700
Message-Id: <1221348611.3323.25.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan,

Anecdotally, based on your past testing of dvgrab, do you get the
impression that it is more stable on juju with OHCI 1.0 controllers or
OHCI 1.1 controllers?  Or do they both seem perfectly stable?

Based upon my investigation of this new crash with my patches, I believe
I've found a bug with juju OHCI 1.1 iso reception that's been present
for a while.  It would cause intermittent frame corruption, dropped
frames, or possibly an occasional crash with dvgrab.  Have you seen that
in your recent experience?

Thanks,
David




