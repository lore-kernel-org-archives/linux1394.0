Message-ID: <4327219F.8090002@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <4325D4DD.501@monom.org> <43261D16.4070403@s5r6.in-berlin.de>
In-Reply-To: <43261D16.4070403@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 12:00:16 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Stefan Richter wrote:
> I am not the best qualified to comment on this. But I believe the 
> background is that the node entries, including their sysfs 
> representation, are primarily internal objects of the ieee1394 core 
> itself. 

Yep, that is what the code says too :) If I understand this correctly
the node events have to be reported with kobject_hotplug.

cheers,
daniel



