Message-ID: <492646D1.8060303@redhat.com>
Date: Fri, 21 Nov 2008 00:27:45 -0500
From: Jarod Wilson <jarod@redhat.com>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH 10/10] Fix segfault in juju's handle_arm_request
References: <20080930210532.GA13543@hovland.org>	<tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
	<tkrat.cb3a0b9b7ceeb355@s5r6.in-berlin.de>
In-Reply-To: <tkrat.cb3a0b9b7ceeb355@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Erik Hovland <erik@hovland.org>

Stefan Richter wrote:
> The buffer pointers were uninitialized, leading to segfault in memcpy.
> Bug report and initial version of the fix by Adrian Knoth.

A *huge* thank you for this patch. With this applied, I can finally pull 
video off a high-def cable box's firewire port w/the juju stack now. 
(just using test-mpeg2 from libiec61883 atm, but it should work in 
mythtv too, will test that sooner or later here).

--jarod



