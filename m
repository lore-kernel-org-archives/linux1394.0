Message-ID: <4CC40EC3.6080406@s5r6.in-berlin.de>
Date: Sun, 24 Oct 2010 12:47:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: fix TI TSB82AA2 regression since 2.6.35
References: <tkrat.e62242bd924b1d5b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.e62242bd924b1d5b@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> The fact that some card EEPROMs do not program these enhancements may be
> related to TSB81BA3 phy chip errata, if not to bugs of TSB82AA2 itself.

More like the latter, possibly together with issues in the SBP-2 targets.
http://thread.gmane.org/gmane.linux.kernel.firewire.user/4013/focus=4029
http://thread.gmane.org/gmane.linux.kernel.firewire.user/4013/focus=4031

> We could re-add these configuration steps, but only conditional on a
> whitelist of cards on which these enhancements bring a proven positive
> effect.

Easy to say, but relevant cards apparently lack useful identifiers.
http://thread.gmane.org/gmane.linux.kernel.firewire.user/4013/focus=4035
Which is not so surprising in retrospect since the original problem is with
the card's EEPROM contents...

Clemens, how significant was "fix up configuration of TI chips" for
Dawicontrol cards?  And what subsystem ID and subsystem vendor ID do they show
in particular?
-- 
Stefan Richter
-=====-==-=- =-=- ==---
http://arcgraph.de/sr/



