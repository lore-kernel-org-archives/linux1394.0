Message-ID: <46C9F0A1.6030209@s5r6.in-berlin.de>
Date: Mon, 20 Aug 2007 21:50:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: log posted write errors
References: <tkrat.d1759f2ae0fc3453@s5r6.in-berlin.de>
In-Reply-To: <tkrat.d1759f2ae0fc3453@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

> +	if (event & OHCI1394_postedWriteErr) {
> +		/* FIXME:  Report to upper layers? */
> +		fw_error("PCI posted write error\n");
> +	}
> +

Hmm, maybe

	if(unlikely(event & OHCI1394_postedWriteErr)) {

would be appropriate.  This practically never happens.
-- 
Stefan Richter
-=====-=-=== =--- =-=--
http://arcgraph.de/sr/



