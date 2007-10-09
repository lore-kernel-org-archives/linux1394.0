Message-ID: <470C0A25.4060802@s5r6.in-berlin.de>
Date: Wed, 10 Oct 2007 01:09:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: don't let non-irm-capable nodes contend for
	bus-master.
References: <20071009223532.31229.26988.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071009223532.31229.26988.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> @@ -259,6 +259,8 @@ struct fw_card {
>  	struct delayed_work work;
>  	int bm_retries;
>  	int bm_generation;
> +
> +	u8 is_irm_contender : 1;
>  };

Well, as far as current mainline Juju goes:  All cards always are IRMC
because fw-ohci and OHCI guarantee it.  If there is no IRMC found when
examining the topology, then that can only happen if the selfID buffer
contains corrupt data but nevertheless passed the existing sanity checks.
-- 
Stefan Richter
-=====-=-=== =-=- -=-=-
http://arcgraph.de/sr/

