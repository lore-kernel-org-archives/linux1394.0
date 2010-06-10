Message-ID: <4C115027.4020309@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 22:50:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 11/16] firewire: add CSR PRIORITY_BUDGET support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-12-git-send-email-clemens@ladisch.de>
	<4C113DD3.9050601@s5r6.in-berlin.de>
In-Reply-To: <4C113DD3.9050601@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> If supported by the OHCI controller, implement the PRIORITY_BUDGET
>> register, which is required for nodes that can use asynchronous
>> priority arbitration.
> 
> To be precise, it shall be implemented on nodes that "use", not "can
> use", priority arbitration.
> 
>> To allow the core to determine what features the lowlevel device
>> supports, add a new card driver callback.
> 
> Or you could just store it into a card->priority_budget_pri_max instead
> of an ohci->pri_req_max.
> 
> However, I don't see a point in adding this feature.

Without the get_features hook, the code footprint might be more
palatable though (to me, that is...), so perhaps this is more of a "why
not" than a "why".
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



