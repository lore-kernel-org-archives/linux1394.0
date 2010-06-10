Message-ID: <4C10FDDB.9030209@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 16:59:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 04/16] firewire: add read_csr_reg driver callback
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-5-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-5-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> To prepare for the following additions of more OHCI-implemented CSR
> registers, replace the get_cycle_time driver callback with a generic
> CSR register callback.

OK.

Though the changelog describes it not too well.  At first I though that
autonomous CSR resources had anything to do with it, but it is of course
about something else.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



