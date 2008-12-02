Message-ID: <4934F0DC.4010601@s5r6.in-berlin.de>
Date: Tue, 02 Dec 2008 09:25:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ISO channel allocation in libraw1394 with Juju
References: <20081202010802.GK2348@ltw.loris.tv>
	<4934EDCD.1050503@s5r6.in-berlin.de>
In-Reply-To: <4934EDCD.1050503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> That would be a bug, unless channel 1 was really already allocated at
> the IRM.  If you switch on AT/AR event logging of firewire-ohci, you see
> the register contents in the payloads of quadlet read responses and lock
> responses.  Look at transactions to address fffff0000224.

Actually that's wrong.  Payloads of lock transactions aren't logged, and
transactions to the local node (which often is the IRM) aren't logged at
all because they don't generate interrupt events.
-- 
Stefan Richter
-=====-==--- ==-- ---=-
http://arcgraph.de/sr/



