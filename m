From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308074020.GA492@phunnypharm.org>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org> <20030308001546.A17043@morpheus> <20030308052951.GD4435@phunnypharm.org> <20030308010000.A17881@morpheus> <1047108469.1041.10.camel@titanium>
Mime-Version: 1.0
In-Reply-To: <1047108469.1041.10.camel@titanium>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 23:43:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, dan@dennedy.org

> I could be wrong about this, but other places that do similar
> list_entry()'s go with driver_list rather than node_list. 

Both of those locations are correct. The unit_directories are connected
to the nodes unit_directories' list via their own node_list member.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



