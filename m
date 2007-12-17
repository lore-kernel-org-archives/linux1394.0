Message-ID: <47667457.4080208@s5r6.in-berlin.de>
Date: Mon, 17 Dec 2007 14:06:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: userspace API documentation update
References: <1197881577.4549.24.camel@pisces.mit.edu>
In-Reply-To: <1197881577.4549.24.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> My goal is to define exactly what the semantics of this interface are,
> so we can then update both the driver and existing applications to
> conform to the spec.  The documentation I have written here should match
> the semantics already used by libraw1394 in its use of Juju.  libdc1394
> does not currently conform, and if these specs are approved, libdc1394
> would be updated to match.

Just a short comment without having looked at the actual patch yet:

As yet, a juju-fied libraw1394 has to my knowledge only been distributed
in Fedora.  The mainline libraw1394 source distribution doesn't even
contain the juju-backend yet.  Which is bad and good.  So, even though
the juju ABI has been in mainline Linux for several months now, I don't
consider ourselves in a position yet where the usual rules for userspace
ABI stability apply.  (Simple summary of those rules:  You cannot ever
change anything, except for cleanly separated extensions.)

Of course we should try not to make the Fedora folks' life harder than
it already is.
-- 
Stefan Richter
-=====-=-=== ==-- =---=
http://arcgraph.de/sr/



