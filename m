Message-ID: <42D2BCE0.6080809@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: raw1394 backlog (was Re: Sync with Linus, getting back to fluid development)
References: <20050710000704.GB2972@phunnypharm.org>
In-Reply-To: <20050710000704.GB2972@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 11:41:27 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Matthias <t-stop@gmx.de>

Ben Collins wrote:
> If there are any outstanding issues that have not been resolved,
> bring them up now.

Here is an issue brought up in May, but I don't know if this is one to
be resolved soon. According to the submitter,
  - raw1394 grabs host_info_lock unnecessarily and may lock dead on SMP
    if userspace is unresponsive,
  - write requests to ARM buffers may consume memory endlessly and lead
    to a DoS condition if userspace is unresponsive.
http://marc.theaimsgroup.com/?l=linux1394-devel&m=111686572002047

I don't use raw1394 as a programmer and can't give qualified commments on
the problem report and proposed solution. Mathias, maybe you should repost
patch and explanation to have them discussed.
-- 
Stefan Richter
-=====-=-=-= -=== -=-==
http://arcgraph.de/sr/



