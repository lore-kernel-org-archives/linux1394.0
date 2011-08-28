Date: Sun, 28 Aug 2011 13:02:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RFC  support for TSB41BA3D
Message-ID: <20110828130232.354abcdd@stein>
In-Reply-To: <4E5A1991.9010408@gatzka.org>
References: <4E514CE9.1070606@gatzka.org> <20110821230944.40a8beea@stein>
	<4E59D758.7070903@gatzka.org> <20110828120823.3d1b273e@stein>
	<4E5A1991.9010408@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Aug 28 Stephan Gatzka wrote:
> Personally, I would go with your first suggestion and make it a quirk 
> only for TSB82AA2 and TSB12LV26. Adding other LLC is just another quirk 
> table entry.

Makes sense too, since TSB82AA2, TSB82AA2B, and TSB12LV26 are the only
OHCI-1394 LLCs from Texas Instruments without integrated PHY which are
(a) still being produced, (b) recent enough to be at least remotely likely
to be paired with TSB41BA3D.
-- 
Stefan Richter
-=====-==-== =--- ===--
http://arcgraph.de/sr/



