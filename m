Message-ID: <479CE8D3.5050708@s5r6.in-berlin.de>
Date: Sun, 27 Jan 2008 21:25:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Old libc's don't support inotify.
References: <20080117141850.GE9371@fitfioullt278>
	<20080118065452.GG9371@fitfioullt278>
In-Reply-To: <20080118065452.GG9371@fitfioullt278>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Mikko Rapeli <mikko.rapeli@teleca.com>

Mikko Rapeli wrote on 2008-01-18:
> Sorry, not subscribed. Please cc me in.

Sorry, I didn't notice that my MUA dropped your address.  (It is
actually etiquette on most Linux kernel related mailinglists to keep
everyone in a thread Cc'ed.)

> In Debian case it's just the libc that's old and there is an inotify-tools
> package which provides <inotifytools/inotify.h> too. I thought it would
> be more portable to just embed inotify-nosys.h like is done in
> avahi-daemon.
> 
> But the patches are just for those who'd like to test the juju stuff on 
> older and stable setups.

OK.  I updated the library related section at wiki.linux1394.org now and
added links to your patches there.
-- 
Stefan Richter
-=====-==--- ---= ==-==
http://arcgraph.de/sr/



