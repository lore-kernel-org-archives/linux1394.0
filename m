Date: Thu, 5 Mar 2009 19:40:25 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: broadcast channel support
In-Reply-To: <20090223205934.GB8946@redhat.com>
Message-ID: <tkrat.c2348e31425e2a6c@s5r6.in-berlin.de>
References: <20090223205934.GB8946@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 23 Feb, Jay Fenlason wrote:
> +	default:
> +		fw_notify("node %x read broadcast channel failed %x\n",
> +			  node_id, rcode);

This message will appear quite often when something is plugged out
(fails with RCODE_GENERATION), and also of course if devices are present
which simply don't implement the register.  I have got several of those:
One or two older CD-RWs, an IIDC camera, two or three AV/C devices.

Nevertheless and although I want to tweak the broadcast channel
allocation/ propagation code RSN, I am going to commit your patch to
linux1394-2.6.git later tonight.
-- 
Stefan Richter
-=====-==--= --== --=-=
http://arcgraph.de/sr/




