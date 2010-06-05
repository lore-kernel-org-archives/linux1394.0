Message-ID: <4C0A5B02.70706@s5r6.in-berlin.de>
Date: Sat, 05 Jun 2010 16:11:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] firewire: cdev: allow multiple iso contexts
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de>
	<4BF10F08.20204@ladisch.de> <4BF10F69.10306@ladisch.de>
In-Reply-To: <4BF10F69.10306@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote on 2010-05-17:
> Move the iso context handling from the client structure into a separate
> client_resource-handled structure to allow multiple iso contexts per
> file handle.
> 
> Loosely based on firewire-multiple-iso-dma-contexts.patch by
> Jay Fenlason <fenlason@redhat.com>.
[...]
> @@ -885,33 +912,63 @@ static int ioctl_create_iso_context(stru
[...]
> +	a->handle = r->resource.handle;
[...]
> -	/* We only support one context at this time. */
> -	a->handle = 0;

libraw1394 currently assumes that the (supposedly opaque) kernel handle
always is 0.  But I think this will keep working nevertheless, by lucky
accident.  The way how libraw1394 is implemented causes the iso context
handle to be returned to be the very first available idr key, which in
turn happens to be 0.
-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/



