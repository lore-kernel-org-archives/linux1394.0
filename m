Message-ID: <476D20CD.1030807@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 15:35:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Bug fixes for packet-per-buffer support
References: <1198095998.2797.40.camel@pisces.mit.edu>
In-Reply-To: <1198095998.2797.40.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> I would greatly appreciate testing by those who have a DV devices and
> other types of iso streamers to make sure I didn't cause any
> regressions.

As mentioned in the "v3 Dynamically allocate..." thread, I tested it
with dvgrab on FW323 in OHCI 1.0 flavor and only got the minor (?)
regression due to that other patch.

> Stefan, with this patch, I'm hoping that libdc1394 will work with all
> your OHCI 1.0 controllers now.

Seems to work fine with coriander on the FW323.  Have yet to try this on
the PC with the four or so other cards.
-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



