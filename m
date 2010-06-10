Message-ID: <4C110080.7000608@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 17:10:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 04/16] firewire: add read_csr_reg driver callback
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-5-git-send-email-clemens@ladisch.de>
	<4C10FDDB.9030209@s5r6.in-berlin.de>
In-Reply-To: <4C10FDDB.9030209@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> To prepare for the following additions of more OHCI-implemented CSR
>> registers, replace the get_cycle_time driver callback with a generic
>> CSR register callback.
> 
> OK.
> 
> Though the changelog describes it not too well.

Wait, not 100.00% OK:

>> --- a/drivers/firewire/ohci.c
>> +++ b/drivers/firewire/ohci.c
[...]
>> +	default:
>> +		WARN_ON(1);
>> +		return 0;
>> +	}
>> +}

May require
+#include <linux/bug.h>
the next time somebody reorganizes core kernel headers.

But this could be a follow-on patch, unless you have a great idea for a
better changelog also. :-)
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



