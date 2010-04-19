Date: Mon, 19 Apr 2010 20:08:10 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/4] firewire: ohci: wait for local CSR lock access to
	finish
In-Reply-To: <4BC2DB60.4050900@ladisch.de>
Message-ID: <tkrat.5a60ab98c43943d2@s5r6.in-berlin.de>
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
	<tkrat.737a212fca8195c5@s5r6.in-berlin.de>
	<4BC2DA80.8050406@ladisch.de> <4BC2DB60.4050900@ladisch.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Committed to linux1394-2.6.git#fixes:

Clemens Ladisch (4):
      firewire: core: fix retries calculation in iso manage_channel()
      firewire: core: fw_iso_resource_manage: return -EBUSY when out of resources
      firewire: ohci: prevent aliasing of locally handled register addresses
      firewire: ohci: wait for local CSR lock access to finish

Thanks.
-- 
Stefan Richter
-=====-==-=- -=-- =--==
http://arcgraph.de/sr/




