Message-ID: <44996FDF.7010407@s5r6.in-berlin.de>
Date: Wed, 21 Jun 2006 18:12:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [REQUEST] test the influence of linux1394 kernel drivers on
	scheduling latency
References: <449874F8.6070904@joow.be>
In-Reply-To: <449874F8.6070904@joow.be>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: jackit-devel <jackit-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> The problem summary is that running ieee1394 ISO traffic can cause 
> scheduling latency spikes up to 1ms, even for RT threads with higher 
> priority.

Do your patches to lower CPU utilization show any influence?

Do you get 1394 bus resets while ieee1394stress is running? (You could 
e.g. print raw1394_get_generation(handle) when it starts and when it exits.)
-- 
Stefan Richter
-=====-=-==- -==- =-=-=
http://arcgraph.de/sr/



