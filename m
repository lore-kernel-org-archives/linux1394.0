From: Ben Collins <bcollins@debian.org>
Subject: Re: 1394 Transaction labels
Message-ID: <20021211182032.GL563@hopper.phunnypharm.org>
References: <3DF77E7E.8000009@smarttech.com>
Mime-Version: 1.0
In-Reply-To: <3DF77E7E.8000009@smarttech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 10:22:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Lovece <benjaminl@smarttech.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 11, 2002 at 11:05:50AM -0700, Benjamin Lovece wrote:
> Hi, I've been doing some work with Linux, and trying to get it to talk 
> to our cameras properly.  I encountered a problem with the transaction 
> labels before, in the early driver versions, and it seems some work has 
> been done to fix it.  However, I'm not sure as to why whoever wrote the 
> code, chose to setup tlabels for each node, when it's actually tlabels 
> per bus.  So right now, under the hpsb_get_tlabel, to get a tlabel, they 
> index into the tpool structure array.  This however, should be a single 
> item, not an array, or have it be an item per bus, not per node, as it 
> is now.  Otherwise, the tlabels seem to work at the beginning, but then 
> they deteriorate into pretty bizarre situations. I've tried the solution 
> out myself, and seen it on our 1394 bus analyzer, and it works.  If 
> whoever's responsible for the code has any questions about what I'm 
> saying, feel free to send me an email.
> benjamin

AFAIK, tlabels are per node. We have one pool that is used for
broadcasts though.

Point to me as the "person who wrote the code" :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



