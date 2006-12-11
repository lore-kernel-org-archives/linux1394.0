Message-ID: <457D2FA3.3060608@s5r6.in-berlin.de>
Date: Mon, 11 Dec 2006 11:14:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso resource allocation (was Re: [ANNOUNCE] New firewire stack)
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>	<1165474007.20144.23.camel@pisces.mit.edu>	<59ad55d30612090848nda83389t77262f858bfc7000@mail.gmail.com>
	<457B3AAE.60203@s5r6.in-berlin.de> <20061211075007.45560@gmx.net>
In-Reply-To: <20061211075007.45560@gmx.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: krh@bitplanet.net, dcm@mit.edu, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Alexander Neundorf wrote:
> Von: Stefan Richter <stefanr@s5r6.in-berlin.de>
...
>> IMO bus resets should only be issued
>>  - if the local ROM was changed,
>>  - if the local node is bus manager or IRM and has to issue the bus
>>    reset in this role as mandated by the spec.
...
> AFAIK e.g. on OS X a bus reset is issued whenever an application which
> uses firewire exits. So they seem to handle it this way.

There is no reason to copy such a disruptive and uncooperative behavior.
We don't want to limit our stack to desktop/ home user applications
where a bus reset now and then perhaps magically "fixes" issues with
application shutdown. If people run buggy programs which do not
deallocate iso resources or do not properly shutdown whatever protocol
they run, or if they have buggy consumer devices which are brought to
reason by such crude measures as a bus reset, then they can always plug
the cable out and in. But please don't introduce such wrong behavior
into our drivers or low-level libraries as a "standard" --- after all
those years we gradually made the stack more and more spec-compliant and
cooperative.
-- 
Stefan Richter
-=====-=-==- ==-- -=-==
http://arcgraph.de/sr/



