Message-ID: <44997FDE.8000009@joow.be>
Date: Wed, 21 Jun 2006 19:20:30 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] [REQUEST] test the influence of linux1394 kernel
	drivers on scheduling latency
References: <449874F8.6070904@joow.be> <44996FDF.7010407@s5r6.in-berlin.de>
In-Reply-To: <44996FDF.7010407@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: jackit-devel <jackit-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Pieter Palmers wrote:
>> The problem summary is that running ieee1394 ISO traffic can cause 
>> scheduling latency spikes up to 1ms, even for RT threads with higher 
>> priority.
> 
> Do your patches to lower CPU utilization show any influence?

Not tested yet. I have a hunch that the removal of the dummy read might 
improve the situation. But I haven't investigated this yet.

> 
> Do you get 1394 bus resets while ieee1394stress is running? (You could 
> e.g. print raw1394_get_generation(handle) when it starts and when it exits.)

As far as I can tell there are no bus resets, but I'll check.

Pieter



