Message-ID: <4BD0B35F.90103@s5r6.in-berlin.de>
Date: Thu, 22 Apr 2010 22:36:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Additional issues with libraw1394 & juju
References: <1271959569.3190.377.camel@thor>
	<4BD0A277.9050707@s5r6.in-berlin.de>
In-Reply-To: <4BD0A277.9050707@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Peter Hurley wrote:
>> if the client continues to re-transact after an
>> RCODE_SEND_ERROR, the flush timer will continually get pushed up which
>> stalemates the client (no transaction will ever be possible until the
>> client gives up).
> 
> IIRC, the flush timer update issue has been pointed out as a
> theoretically possible one a while ago.  Until now it wasn't reported to
> show up in real world usage.

The fundamental issue here is that fw-core's transaction handling takes
a shortcut and doesn't look at the actual age of unfinished outbound
transactions when it aborts them.  Unless there is a simpler short-term
fix, your issue would correctly be addressed by transaction timeout
based on actual request timestamps.  Together with that, the regime to
arm the flush timer needs to be changed to _only_ arm it
  - from the timer routine itself as long as the list of pending
    outbound transactions isn't empty,
  - from fw_send_request only if this list is empty.

The timestamping part of the transaction layer issues is recorded as a
need-to-do, but I for one haven't been able to spend time on it yet.
https://ieee1394.wiki.kernel.org/index.php?title=To_Do&diff=1374&oldid=1361

On a related note, AFAIR firewire-ohci already records packet
transmission timestamps (when did a request packet hit the wire
according to the bus's cycle clock) but this is as yet unused by the
core.  The old ohci1394--ieee1394 stack also never cared for the OHCI
AT-req event timestamp (instead it determines the age of a transaction
by the local clock from when a request is submitted from core to
ohci1394).  Since there is no experience with these hardware timestamps,
I am worried whether there is OHCI hardware that provides buggy
timestamps.  It seems that OHCI IR timestamps are generally OK, but what
does this say about AT?
-- 
Stefan Richter
-=====-==-=- -=-- =-==-
http://arcgraph.de/sr/



