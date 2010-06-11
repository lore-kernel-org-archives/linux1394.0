Message-ID: <4C11E9B1.2050003@ladisch.de>
Date: Fri, 11 Jun 2010 09:45:53 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 04/16] firewire: add read_csr_reg driver callback
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-5-git-send-email-clemens@ladisch.de>
	<4C10FDDB.9030209@s5r6.in-berlin.de>
	<4C110080.7000608@s5r6.in-berlin.de>
In-Reply-To: <4C110080.7000608@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>> Clemens Ladisch wrote:
>>> +		WARN_ON(1);
> 
> May require
> +#include <linux/bug.h>
> the next time somebody reorganizes core kernel headers.

Anybody who'd contemplate removing bug.h from kernel.h would clearly
enjoy the task of adding this header to many files all over the kernel,
so we shouldn't deprive him of that.  ;-)

> "read_csr_reg" = "read Control and Status Register(s) register".

"CSR" names the architecture, not a register, so strictly speaking this
isn't duplication.  However, "read_csr" certainly isn't any worse.


Regards,
Clemens



