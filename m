From: "James Goodwin" <jamesg@filanet.com>
Subject: RE: RFC: patch to change sbp2's default scsi behavior
Message-ID: <OLEAJILPACPICKCLJJHCOELFDEAA.jamesg@filanet.com>
MIME-Version: 1.0
In-Reply-To: <20021021173157.GE536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:44:05 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Ok. How about I leave the the serialize_io option. Both problem cases
> you mention will likely show up the same way, so perhaps we should have
> one way to fix them.

Sounds good. Will make it easier to help trouble-shoot end user problems.
=)

> Was there ever a way to determine the firmware reliably for these
> devices?

I have a Western Digital HD which shows the problem with heavy overlapped
stress, and an older QPS CD-RW which shows a problem if any sbp2 activity is
on-going to other nodes. Don't have any specific firmware information, but
I'll take a quick look and see if there is a good way to identify these
devices.

Cheers,
--James





