From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308010000.A17881@morpheus>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org> <20030308001546.A17043@morpheus> <20030308052951.GD4435@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030308052951.GD4435@phunnypharm.org>; from bcollins@debian.org on Sat, Mar 08, 2003 at 12:29:51AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 22:01:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, dan@dennedy.org

I applied Steve's patch to the linux-2.4 branch.

*however* I am still seeing at least one crash. (this appears to be
unrelated to Steve's patch, it was probably introduced earlier).

When I unloaded ohci1394.o I got an OOPS on line 796 of nodemgr.c
(in nodemgr_free_unit_directories()):

if (ud->driver && ud->driver->disconnect)
	ud->driver->disconnect(ud);

ud->driver was not NULL, but it was pointing to an invalid block of
memory, so the access to ud->driver->disconnect caused an OOPS.

Does this ring a bell for anyone?

Regards,
Dan



