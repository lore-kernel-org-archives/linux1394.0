Date: Mon, 11 Dec 2006 08:50:07 +0100
From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
In-Reply-To: <457B3AAE.60203@s5r6.in-berlin.de>
Message-ID: <20061211075007.45560@gmx.net>
MIME-Version: 1.0
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
	<1165474007.20144.23.camel@pisces.mit.edu>
	<59ad55d30612090848nda83389t77262f858bfc7000@mail.gmail.com> 
	<457B3AAE.60203@s5r6.in-berlin.de>
Subject: Re:  iso resource allocation (was Re: [ANNOUNCE] New firewire stack)
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, krh@bitplanet.net
Cc: dcm@mit.edu, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net


Von: Stefan Richter <stefanr@s5r6.in-berlin.de>

> Kristian Høgsberg wrote:
> > On 12/7/06, David Moore <dcm@mit.edu> wrote:
...
> > I've been thinking about this too, and I also think this is something
> > we may need to handle in the kernel.  On the other hand, if the kernel
> > just issued a bus reset when an application released the device
> > handle, those resources would be freed automatically.
> 
> IMO bus resets should only be issued
>  - if the local ROM was changed,
>  - if the local node is bus manager or IRM and has to issue the bus
>    reset in this role as mandated by the spec.
> 
> *If* you are going to centralize _resource allocation_, then centralize
> also _resource re-allocation_ and _de-allocation_. But don't misuse
> bus resets as a shortcut iso resource deallocation. That would be very
> uncooperative.

AFAIK e.g. on OS X a bus reset is issued whenever an application which uses firewire exits. So they seem to handle it this way.

Bye
Alex

-- 
"Ein Herz für Kinder" - Ihre Spende hilft! Aktion: www.deutschlandsegelt.de
Unser Dankeschön: Ihr Name auf dem Segel der 1. deutschen America's Cup-Yacht!



