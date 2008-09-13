Message-ID: <48CB85EF.5010002@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 11:20:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] firewire: Move iso header processing to user context
References: <1219726078.9741.20.camel@pisces.mit.edu>
	<48CB7965.4050409@s5r6.in-berlin.de>
In-Reply-To: <48CB7965.4050409@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> With patch 1 and 2 applied, dvgrab 3.1 + libiec61883 v1.1.0 + libraw1394 
> v2.0.0 continues to work with a miniDV camcorder + OHCI 1.0 Agere FW323 
> on x86-64.
> 
> Before the patches, "time dvgrab -d 20s" measures
> real    ~20.6s
> user    ~0.1s
> sys    ~1.6s
> (measured on 2.66 GHz Core 2 Duo, with on-demand cpufreq governor 
> slowing it down to 1.0 GHz when idle)

2.33 GHz Core 2 Duo actually.  And kernel 2.6.27-rc6.

> After the two patches I get
> real    ~20.7s
> user    ~0.1s
> sys    ~1.7s
> However, I did each measurement with two attempts only, so the apparent 
> result of 6% increase in CPU utilization may not be accurate.

Same procedure with same userland software, but on i686 (x86-32), times 
measured with OHCI 1.1 VIA VT6307 | OHCI 1.0 NEC respectively, on a 2.0 
GHz Core 2 Duo (1.0 GHz when idle) with kernel 2.6.26.2:

Before:
real	~20.5s	| ~20.5s
user	~0.1s	| ~0.1s
sys	~0.9s	| ~1.0s

After:
real	~20.5s	| ~20.5s
user	~0.1s	| ~0.1s
sys	~0.9s	| ~1.0s

Each value is from 2 attempts only, hence very inaccurate.  The 6% 
increase on the other PC may simply be within the normal error of 
measurement.

Same with raw1394:
real	~20.5s	| ~20.5s
user	~0.1s	| ~0.1s
sys	~0.7s	| ~0.7s

-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/



