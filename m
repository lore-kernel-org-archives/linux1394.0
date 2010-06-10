Message-ID: <4C115ED8.90101@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 23:53:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 04/16] firewire: add read_csr_reg driver callback
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-5-git-send-email-clemens@ladisch.de>
	<4C10FDDB.9030209@s5r6.in-berlin.de>
	<4C110080.7000608@s5r6.in-berlin.de>
In-Reply-To: <4C110080.7000608@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> May require
> +#include <linux/bug.h>
> the next time somebody reorganizes core kernel headers.
> 
> But this could be a follow-on patch,

Furthermore:
"read_csr_reg" = "read Control and Status Register(s) register".
I am going to send a patch that renames it.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



