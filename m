Message-ID: <55595.131.234.108.52.1139403443.squirrel@secure.sipsolutions.net>
In-Reply-To: <43E8E6A9.50808@s5r6.in-berlin.de>
References: <1139310477.25972.15.camel@localhost>
    <43E8E6A9.50808@s5r6.in-berlin.de>
Subject: Re: distinguishing remote/local nodes?
From: "Johannes Berg" <johannes@sipsolutions.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 04:58:04 2006
Content-Type: text/plain;charset=iso-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I'd say
> 	node_entry->nodeid == node_entry->host->node_id &&
> 	hpsb_node_entry_valid(node_entry)

thanks, will add this to mem1394 shortly (when I have all the cleanups
from your and everybody else's comments in).

johannes



