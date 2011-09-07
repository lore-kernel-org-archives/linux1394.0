Date: Wed, 7 Sep 2011 14:34:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC] Add support for TSB41BA3D phy
Message-ID: <20110907143457.1de5f462@stein>
In-Reply-To: <201109070751.p877pM4T006634@post.webmailer.de>
References: <201109070751.p877pM4T006634@post.webmailer.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 07 Stephan Gatzka wrote:
> > > +	if (reg < 0)
> > > +		return self_id_count;
> > 
> > Hmm.  Not sure if this is the best way of failure exit.
> 
> The intention was to have only a minimum impact on the existing code.
> But of course I can implement more elaborate things.

I tend to think that this code should not rely on the upper layer
(core-topology.c) to catch inconsistencies when the local PHY's self ID
could not be assembled.
-- 
Stefan Richter
-=====-==-== =--= --===
http://arcgraph.de/sr/



