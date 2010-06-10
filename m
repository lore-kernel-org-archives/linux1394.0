Message-ID: <4C112FCB.6000005@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 20:32:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 09/16] firewire: add CSR BUS_TIME support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-10-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-10-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Implement the BUS_TIME register, which is required for cycle master
> capable nodes and tested for by the Base 1393 Test Suite.  Even when
> there is not yet bus master initialization support, this register allows
> us to work together with other bus masters.

(Nit pick: "bus manager".)

Looks OK.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



