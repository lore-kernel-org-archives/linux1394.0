Message-ID: <4BC354CB.9090406@s5r6.in-berlin.de>
Date: Mon, 12 Apr 2010 19:13:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/4] firewire: core: fw_iso_resource_manage: return -EBUSY
	when out of resources
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
	<tkrat.737a212fca8195c5@s5r6.in-berlin.de>
	<4BC2DA80.8050406@ladisch.de> <4BC2DB46.3080509@ladisch.de>
In-Reply-To: <4BC2DB46.3080509@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Returning -EIO for all errors would not allow clients to determine if
> the resource allocation process itself failed, or if the resources are
> not available.  (The latter information is needed by CMP to synchronize
> restoring of overlayed connections after a bus reset.)

Is it?  I haven't read the spec as carefully yet as necessary; I was
under the impression that the who-does-what WRT reallocation can be
concluded from the plug registers.
-- 
Stefan Richter
-=====-==-=- -=-- -==--
http://arcgraph.de/sr/



