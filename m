Date: Sat, 5 Jun 2010 22:06:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH update] firewire: expose extended tcode of incoming lock
	requests to (userspace) drivers
In-Reply-To: <tkrat.3f11c97eae129821@s5r6.in-berlin.de>
Message-ID: <tkrat.eec61970a72640ee@s5r6.in-berlin.de>
References: <20100518145732.GA18788@redhat.com>
	<tkrat.3f11c97eae129821@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

On  5 Jun, Stefan Richter wrote:
> Date: Tue, 18 May 2010 10:57:33 -0400
> From: Jay Fenlason <fenlason@redhat.com>
> 
> When a remote device does a LOCK_REQUEST, the core does not pass
> the extended tcode to userspace.  This patch makes it use the
> juju-specific tcodes listed in firewire-constants.h for incoming
> requests.
> 
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>
> 
> This matches how tcode in the API for outbound requests is treated.
> Affects kernelspace and userspace drivers alike, but at the moment there
> are no kernespace drivers that receive lock requests.
> 
> Split out from a combo patch, slightly reordered, changelog reworded.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

PS:  We break compatibility here, but I think the impact is so minuscule
that it does not justify any kind of forwards/ backwards compatibility
measures.
-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




