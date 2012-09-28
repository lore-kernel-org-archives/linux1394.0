Date: Fri, 28 Sep 2012 10:51:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: finding guids of local fw devices
Message-ID: <20120928105138.611768bc@stein>
In-Reply-To: <1343232844.2377.26.camel@thor>
References: <500DA367.2050303@redhat.com> <20120724020400.5f026290@stein>
	<500DEE4A.7020804@redhat.com> <500E48CF.70809@bootc.net>
	<500ED9F7.5060109@redhat.com> <500EE095.2020400@bootc.net>
	<500EECD0.6020300@redhat.com> <500F0BFC.3030103@bootc.net>
	<500F38C5.7020104@redhat.com> <20120725082030.4bdb038c@stein>
	<1343232844.2377.26.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Andy Grover <agrover@redhat.com>, linux1394-devel@lists.sourceforge.net, target-devel@vger.kernel.org

On Jul 25 Peter Hurley wrote:
> does the present stack provide any
> guarantee that the local unit device is probed/created before the
> corresponding remote unit device is probed/created?
> 
> Take the case where a unit driver on the local node adds a Config ROM
> unit directory. Then, at some subsequent bus reset, the remote node
> builds the topo tree and creates a unit device for (from its POV) the
> remote unit. Is it possible that the local node has not yet built the
> topo tree and created the local unit device?

Most likely, both the local node and the remote node start the reprobing
procedure at the same time (after the selfID-complete event, after the
bus reset which the local node initiated in order to advertise the change
of the Config ROM).  After that, the remote node obviously has to go
through the asynchronous 1394 I/O in order to fetch the changed Config
ROM, whereas the local node gets it immediately from RAM.  This makes it
extremely unlikely --- but not impossible --- that the remote node
finishes this before the local node.
-- 
Stefan Richter
-=====-===-- =--= ===--
http://arcgraph.de/sr/



