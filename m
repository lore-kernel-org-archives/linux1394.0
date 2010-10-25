Message-ID: <4CC55099.1060602@ladisch.de>
Date: Mon, 25 Oct 2010 11:40:41 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 0/4] AR fixes
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Freddie Witherden <freddie@witherden.org>

 drivers/firewire/ohci.c |   88 +++++++++++++++++++++++++++++-----------
 1 file changed, 65 insertions(+), 23 deletions(-)

As it turns out, what breaks asynchronous transfers is the asynchronous
reception code which writes over everybody else's memory.

Only the first two patches are for bugs that occur in practice; the
third one is interesting because it also speeds up the AR tasklet
a little; the fourth one is theoretical.

The ar_context_tasklet() function is way too complex now; I'm going to
rewrite it completely.

I haven't been able to find any remaining errors when running this
little test program: <http://www.alsa-project.org/~clemens/async-test.c>.
(To be precise, "running" does not mean "stopping"; there seems to be
a problem with the contents of packets that are sent out while being
cancelled.)


Regards,
Clemens



