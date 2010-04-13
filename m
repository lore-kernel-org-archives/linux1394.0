Message-ID: <4BC41D9F.1010609@ladisch.de>
Date: Tue, 13 Apr 2010 09:30:39 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/4] firewire: core: fw_iso_resource_manage: return -EBUSY
	when out of resources
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
	<tkrat.737a212fca8195c5@s5r6.in-berlin.de>
	<4BC2DA80.8050406@ladisch.de> <4BC2DB46.3080509@ladisch.de>
	<4BC354CB.9090406@s5r6.in-berlin.de>
In-Reply-To: <4BC354CB.9090406@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > Returning -EIO for all errors would not allow clients to determine if
> > the resource allocation process itself failed, or if the resources are
> > not available.  (The latter information is needed by CMP to synchronize
> > restoring of overlayed connections after a bus reset.)
> 
> Is it?  I haven't read the spec as carefully yet as necessary; I was
> under the impression that the who-does-what WRT reallocation can be
> concluded from the plug registers.

When multiple clients had a connections in the output plug, they all try
first to allocate the resources.  The CMP says that whoever gets the
resources adds his connection first, i.e., all others have to wait for
one connection to appear in the oPCR before adding their own.

The standard gives no reason for that wait, but I'd guess it is to
detect rogue applications that ignore isoch_resource_delay or grab the
wrong channel and so happen to steal somebody else's resources.

Anyway, the purpose of this patch is to differentiate "somebody else
got the resource first" from "resource allocation is not possible".


Regards,
Clemens



