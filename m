Message-ID: <41CE8889.70503@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: feature patch: IRM duties in nodemgr.c
References: <41CCE8EC.9030307@s5r6.in-berlin.de>
In-Reply-To: <41CCE8EC.9030307@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 26 01:46:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> In nodemgr_host_thread():
> 
>  - Wait 625ms instead of 250ms after bus resets before other actions,
>    i.e. IRM duties and scanning of nodes. The 625ms are the mandatory
>    timeout before an IRM checks for the presence of a bus manager. This
>    pause is of course not necessary for the local node management in
>    itself, i.e. for the scanning of the bus. It is just a simple and
>    lazy solution to avoid double event management.

Or maybe we should split bus management and node management into two 
different host threads. This would allow for all kinds of heuristics in 
node mgmt (when to scan the bus and call driver updates) while still 
being strictly compliant to the spec in bus mgmt.
-- 
Stefan Richter
-=====-=-=-- ==-- ==-=-
http://arcgraph.de/sr/



