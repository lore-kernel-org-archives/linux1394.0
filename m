Date: Tue, 25 Sep 2012 16:26:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: feed /dev/random with devices' GUIDs
Message-ID: <20120925162627.7f327eec@stein>
In-Reply-To: <5028A7F9.4040304@ladisch.de>
References: <5027CFA7.9000100@ladisch.de> <20120812235856.65e2c7d5@stein>
	<5028A7F9.4040304@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 13 Clemens Ladisch wrote:
> Send the GUIDs of newly registered controllers and devices
> to the /dev/random driver to help seed its pools.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-device.c |    3 +++
>  1 file changed, 3 insertions(+), 0 deletions(-)
[...]

Committed to linux1394.git master.
-- 
Stefan Richter
-=====-===-- =--= ==--=
http://arcgraph.de/sr/



