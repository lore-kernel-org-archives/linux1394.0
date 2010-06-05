Message-ID: <20100605202458.23660.qmail@stuge.se>
Date: Sat, 5 Jun 2010 22:24:58 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH libraw1394 4/7] Treat the kernel's iso context handle
	as opaque item.
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
	<tkrat.e4b1eec3a5126983@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.e4b1eec3a5126983@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Libraw1394 must not rely on the kernel always handing out the value 0 as handle of the
> (first) allocated isochronous I/O context.  For now, this assumption is true but it may
> not stay that way forever.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Acked-by: Peter Stuge <peter@stuge.se>



