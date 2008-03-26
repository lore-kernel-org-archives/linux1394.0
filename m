Message-ID: <47EA8535.3060207@s5r6.in-berlin.de>
Date: Wed, 26 Mar 2008 18:17:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: pointgrey dr2-hibw : "Error parsing configrom for node"
References: <20080325160354.GA15991@frolo.macqel>
	<47E92F78.4090509@s5r6.in-berlin.de>
	<20080326110328.GA26775@frolo.macqel>
In-Reply-To: <20080326110328.GA26775@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> For the real work however the new combination juju/libdc1394 does not seem
> ready yet :(, as you can see in my other post.

No, it isn't.  That's mostly because problems only become apparent when
more people start testing it.

The timestamp problem is already known from Coriander which is unable to
display a frame rate if running on top of juju.  This is mentioned on
wiki.linux1394.org/ToDo already.  (BTW, "me too" type of problem reports
are valuable too because they give a picture of how widespread and maybe
how urgent a problem is.)

This page also has a link to bugzilla.kernel.org with a query of all
currently logged bugs in the 1394 kernel drivers.  The bug summaries
typically indicate whether a bug is for the new or the old drivers. This
bug list is however surprisingly short --- not because we are so good at
fixing bugs, but because several bugs of the old drivers are currently
categorized as "won't fix" (see meta bug 10046), and because many of the
currently open bugs of the new drivers are logged in bugzilla.redhat.com
(maybe also at one other distributor bugzilla), but often not copied
into bugzilla.kernel.org for various reasons.

Anyway, as you or anyone else are encountering problems with the drivers
and which are unlikely to be resolved on a short term, feel free to use
the wiki or bugzilla to capture it.  The bugzilla is more a tool for bug
fixers and to some degree for bug reporters, while the purpose of the
wiki is more to give an overview of the state of affairs to end users
and application developers and to provide some usage guidance.
wiki.linux1394.org/JujuMigration also lists some caveats with the new
drivers.
-- 
Stefan Richter
-=====-==--- --== ==-=-
http://arcgraph.de/sr/



