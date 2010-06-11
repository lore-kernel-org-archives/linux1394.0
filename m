Message-ID: <4C11EFE4.5010903@ladisch.de>
Date: Fri, 11 Jun 2010 10:12:20 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Broadcasts?
References: <4C0CDAAF.7080408@ladisch.de> <4C0EA265.3000009@s5r6.in-berlin.de>
	<4C0F49E7.5070805@ladisch.de> <4C0FA214.6010904@s5r6.in-berlin.de>
	<4C10AE8D.5040408@ladisch.de> <4C1169A3.90001@s5r6.in-berlin.de>
In-Reply-To: <4C1169A3.90001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> Determining the desired SPLIT_TIMEOUT value (and optimizing asynchronous
>> priority arbitration by setting PRIORITY_BUDGET) are clearly policy, not
>> mechanism, so this should be done from userspace.  So how about adding
>> some kind of notification that gets triggered after bus reset when the
>> Linux node is BM?

We already have FW_CDEV_EVENT_BUS_RESET, but:

	event->bm_node_id    = 0; /* FIXME: We don't track the BM. */

The bus reset event might be sent before the bus manager election has
completed, so it is doubtful if we can ever fix that in the current API;
sending a second bus reset event after the election might confuse
clients.

> Not necessary.  Just let FFADO continue what it is doing, i.e. just set
> the local node's Split_Timeout.  *If* somebody finds out that there is
> an over-eager bus manager that reverts FFADOs timeout --- but the
> likelihood of that is zero --- then the user could use a tool that sets
> the remote BMs abdicate flag, resets the bus, and sets the desired
> timeout again.

I'm thinking about writing a userspace bus manager.  What to do about
SPLIT_TIMEOUT isn't clear, so the default woule be not to disturb
FFADO's changes, but it would probably be worthwile to disable cmstr
and to set PRIORITY_BUDGET, where appropriate.  Implementing 1394.1 9.5
(broadcasting BUS_TIME more often) would require broadcast support ...


Regards,
Clemens



