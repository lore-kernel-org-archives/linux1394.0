Message-ID: <4F8DD20E.1060005@canonical.com>
Date: Tue, 17 Apr 2012 16:26:54 -0400
From: Ayan George <ayan.george@canonical.com>
MIME-Version: 1.0
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein>
In-Reply-To: <20120417221519.3c80385d@stein>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

On 04/17/2012 04:15 PM, Stefan Richter wrote:
> I am Cc'ing Ayan who already tested the mailed version of the patch but
> alas got bad results:  A connected FireWire drive is now no longer
> detected by the drivers, and there are not even any kernel messages that
> would tell what happened...

Thank you!  I'll pull this right away and test.  What is a preferred way
to gather and submit debugging messages?

I've tried setting debug to -1 and 15 to no avail.

-ayan



