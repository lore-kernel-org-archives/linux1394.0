Subject: Re: RFC, patch: ignore "inactive" link
References: <200210270106.g9R168vZ032157@hirsch.in-berlin.de>
	<20021027012116.GE1521@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021027012116.GE1521@phunnypharm.org>
Message-ID: <m3smysdm8q.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 04:51:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

[...]

> Now, this might look ok, but it wont work as-is, I think. I recall that
> some of these sorts of nodes required a link-on from the host in order
> for them to really be active.

You're right, it shouldn't work, but based on the feedback Stefan has
collected it seems to be a necessary workaround.  I made small patch
to send out link-on packets to these devices, it didn't have any
effect, though.  I think it would okay to put this in nodemgr,
provided a comment is added, describing the problem and mentioning the
problematic devices.

Kristian





