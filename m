From: Erik Andersen <andersen@codepoet.org>
Subject: Re: cold plugged drives and sbp2 login timeouts
Message-ID: <20031023235152.GA10594@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20031023195405.GA7925@codepoet.org> <20031023233142.GA554@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20031023233142.GA554@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 23 23:22:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu Oct 23, 2003 at 07:31:42PM -0400, Ben Collins wrote:
> I'm thinking that nodemgr_node_probe() needs to have the hotplug stuff
> split off, and moved to a new function that is called after
> nodemgr_do_irm_duties(). Give me tonight to work a patch out for this.

That would be great.  It has been this way for the last 4 months,
so I imagine I can handle waiting another day.  :-)

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



