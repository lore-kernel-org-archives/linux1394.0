Message-ID: <439E4390.7080706@yahoo.com>
From: Will Dormann <wdormann@yahoo.com>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
References: <43887CB2.2030305@s5r6.in-berlin.de> <43906957.4090408@yahoo.com> <4390B13C.7080504@s5r6.in-berlin.de>
In-Reply-To: <4390B13C.7080504@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 19:47:01 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> After you tested my patch (and _hopefully_ could confirm that it indeed
> achieved what it is supposed to do...), you could replace the lines
> 
>     if (!host->resume_packet_sent && !nodemgr_send_resume_packet(host))
>             host->resume_packet_sent = 1;
> 
> in drivers/ieee1394/nodemgr.c by a simple
> 
>     nodemgr_send_resume_packet(host);
> 
> This should wake up the device's port quickly after it went into power
> saving mode. It remains to be seen though if usage of the device can
> continue transparently.


Just for the record, I haven't had any trouble with my cable box since
making the above modification 10 days ago.   (In addition to the
original patch)

I think this has fixed the problem for me.


-WD



