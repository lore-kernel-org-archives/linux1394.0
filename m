Subject: Re: [Jackit-devel] [REQUEST] test the influence of linux1394
	kernel drivers on scheduling latency
From: Lee Revell <rlrevell@joe-job.com>
In-Reply-To: <449874F8.6070904@joow.be>
References: <449874F8.6070904@joow.be>
Date: Tue, 20 Jun 2006 18:28:18 -0400
Message-Id: <1150842498.2754.186.camel@mindpipe>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: jackit-devel <jackit-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

On Wed, 2006-06-21 at 00:21 +0200, Pieter Palmers wrote:
> Hi all,
> 
> This weekend I've discovered a (serious) kernel scheduling latency issue 
> with the current ieee1394 kernel drivers. Before I submit something 
> about this to lkml, I'd like some more tests. I've been able to 
> reproduce this on two different machines, so I suspect that this is a 
> more general problem.
> 
> The problem summary is that running ieee1394 ISO traffic can cause 
> scheduling latency spikes up to 1ms, even for RT threads with higher 
> priority.
> 

Latency tracer output please?

Use 2.6.16 with this patch:

http://people.redhat.com/mingo/latency-tracing-patches/latency-tracing-v2.6.16.patch

Lee




