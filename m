Message-ID: <474B41E5.9010207@s5r6.in-berlin.de>
Date: Mon, 26 Nov 2007 23:00:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: External firewire drive dies with "rejecting I/O to
	offline	device"
References: <20071112010031.GA28878@thened.net>
	<4745EEB3.9090205@s5r6.in-berlin.de>
	<20071126034137.GA24021@thened.net>
In-Reply-To: <20071126034137.GA24021@thened.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alec Berryman <alec@thened.net>
Cc: linux1394-devel@lists.sourceforge.net

Alec Berryman wrote:
> Stefan Richter on 2007-11-22 22:03:47 +0100:
>> Did you test the other OSs on the very same PC?
> 
> Yes.  In particular, I did a lot of sustained read/write under FreeBSD
> 7.0-BETA2 and had no problems.

This means that either the other OSs don't trigger the failure
conditions in the first place (whatever these conditions are), or they
are more successful to get out of these conditions again.

There have been proposals for more extensive error recovery attempts in
the sbp2 driver, as its present error handlers don't make use of some
more drastic device reset measures which the SBP-2 protocol offers.  But
I haven't taken the time yet to experiment with these protocol
facilities (it's difficult anyway if I can't make the hardware fail in
ways as required for such tests) and to integrate these proposals.

...
> The warrenty period is coming to an end, and especially after finding
> that it doesn't reliably work under USB in Linux, either, I'm going to
> return the drive

Well, if there is trouble with the USB part as well, then it's likely
that there are flaws in the hardware or firmware which cause or
contribute to the IO errors.  In that case, all bets are off whether
this can be addressed in the drivers.  Of course the fact that the other
OSs do better means that there /is/ indeed something that can be done;
it's just not known what that is...
-- 
Stefan Richter
-=====-=-=== =-== ==-=-
http://arcgraph.de/sr/



