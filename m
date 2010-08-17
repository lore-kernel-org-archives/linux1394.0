Message-ID: <4C6AB741.9050804@s5r6.in-berlin.de>
Date: Tue, 17 Aug 2010 18:22:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>	
	<1281994939.1926.2075.camel@laptop>
	<1281997633.3683.50.camel@jlt3.sipsolutions.net>
In-Reply-To: <1281997633.3683.50.camel@jlt3.sipsolutions.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Peter Zijlstra <peterz@infradead.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Johannes Berg wrote:
> I'm convinced it's a false positive though, question is how to shut it
> up :-)

Is there anyway to differentiate the lockdep naming of shost->host_lock
(initialized in scsi_host_alloc) at runtime by means of the
scsi_host_template instance given to scsi_host_alloc?
-- 
Stefan Richter
-=====-==-=- =--- =---=
http://arcgraph.de/sr/



