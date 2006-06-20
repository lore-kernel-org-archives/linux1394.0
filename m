Message-ID: <449874F8.6070904@joow.be>
Date: Wed, 21 Jun 2006 00:21:44 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: [REQUEST] test the influence of linux1394 kernel drivers on scheduling
	latency
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, jackit-devel <jackit-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>

Hi all,

This weekend I've discovered a (serious) kernel scheduling latency issue 
with the current ieee1394 kernel drivers. Before I submit something 
about this to lkml, I'd like some more tests. I've been able to 
reproduce this on two different machines, so I suspect that this is a 
more general problem.

The problem summary is that running ieee1394 ISO traffic can cause 
scheduling latency spikes up to 1ms, even for RT threads with higher 
priority.

I've written a simple test suite that can be used to reproduce this 
behavior. The only thing needed is a firewire host controller (no 
firewire devices). I'd appreciate it if some people would try the test 
so that I can have an overview of the problem. Of course, this applies 
mostly to people running an -RT patched kernel.

You can find the test suite here: 
http://freebob.sourceforge.net/old/ieee1394-latencytest.tar.gz
see the README for details.

Please report the maximum latency you get and the kernel/hardware you're 
running.

Many thanks,

Pieter Palmers
FreeBoB developer



