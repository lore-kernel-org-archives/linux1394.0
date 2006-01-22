Message-ID: <43D45FF8.3010909@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de> <43D396FF.1030305@xs4all.nl> <43D3AA72.1020600@s5r6.in-berlin.de> <43D3EF45.5080002@xs4all.nl> <43D40169.7060601@s5r6.in-berlin.de> <43D40DAB.9000303@xs4all.nl>
In-Reply-To: <43D40DAB.9000303@xs4all.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 22 20:50:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Brand <brandm@xs4all.nl>
Cc: linux1394-devel@lists.sourceforge.net

Mark Brand wrote:
> What I meant was, as strange as it sounds, with the status FIFO address
> patch I don't seem to get the "errror parsing config rom message"
> anymore with either controller.

Either you applied other patches together with the sbp2 patch, or the 
bridge's firmware becomes unresponsive after sbp2 attempted a login at 
its older fixed address once.

[...]
[aborted commands]
> Could these errors be related to one of the preempt options in the
> kernel configuration? I seem to recall something about this somewhere. I
> have CONFIG_PREEMPT_VOLUNTARY=y.

Such options may influence the behaviour. I am currently using the settings
	# CONFIG_PREEMPT_NONE is not set
	# CONFIG_PREEMPT_VOLUNTARY is not set
	CONFIG_PREEMPT=y
	CONFIG_PREEMPT_BKL=y
and am getting command abortions with at least one type of bridges I 
have here (which was not prone to this under older kernels, i.e. it is 
not likely a bug of the bridge).

> Just out of curiousity, what is the biggest obstacle to getting robust
> ieee1394 device support?:
> -unavailibility of specifications

They are not exactly unavailable, just quite expensive. But even if they 
were much cheaper --- the fact that they have to be purchased is for 
sure one important factor why there are only few people working on Free 
  Software for 1394.

OTOH, the SCSI specs including SBP-2 are freely available --- but they 
are so voluminous that hardly anybody is familiar with more than few 
areas of the SCSI architecture.

> -nonconformant devices

This is less of an issue today at least for most SBP-2 devices and 1394 
host adapters.

> -something else?

Complexity of the involved kernel parts is probably another factor which 
contributes to lack of manpower in development and maintenance. 
Furthermore, the reasons behind sbp2 command abortions may be manifold 
and are hard to determine.
-- 
Stefan Richter
-=====-=-==- ---= =-===
http://arcgraph.de/sr/



