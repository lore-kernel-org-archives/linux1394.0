Message-ID: <4C6BDD77.5040301@s5r6.in-berlin.de>
Date: Wed, 18 Aug 2010 15:17:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>	
	<1281994939.1926.2075.camel@laptop>
	<1281997633.3683.50.camel@jlt3.sipsolutions.net>
	<4C6AB741.9050804@s5r6.in-berlin.de>
In-Reply-To: <4C6AB741.9050804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Peter Zijlstra <peterz@infradead.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> Johannes Berg wrote:
>> I'm convinced it's a false positive though, question is how to shut it
>> up :-)
> 
> Is there anyway to differentiate the lockdep naming of shost->host_lock
> (initialized in scsi_host_alloc) at runtime by means of the
> scsi_host_template instance given to scsi_host_alloc?

So, even though the part of the lockdep report about nesting with a SCSI
host lock was a false positive, it did motivate Clemens' del_timer_sync
-> del_timer replacement, so it was helpful after all.  I guess there is
no immediate need anymore to do something about the conflation of
shost->host_lock instances.
-- 
Stefan Richter
-=====-==-=- =--- =--=-
http://arcgraph.de/sr/



