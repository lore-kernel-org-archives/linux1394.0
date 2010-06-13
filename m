Date: Sun, 13 Jun 2010 23:04:39 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire-cdev extensions: broadcast writes permission, PHY
	packets, get_request_info, and more
In-Reply-To: <tkrat.3ff185079cb29d3a@s5r6.in-berlin.de>
Message-ID: <tkrat.c6cc7a0b70c7bb03@s5r6.in-berlin.de>
References: <20100511161302.GB11700@redhat.com>
	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com>
	<4BEA5C30.5030202@ladisch.de> <4BEA6266.7060105@s5r6.in-berlin.de>
	<4BF10F08.20204@ladisch.de> <4C1536C7.2070400@s5r6.in-berlin.de>
	<tkrat.3ff185079cb29d3a@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> an admin could add a rule to give a user or group
> permission to access local nodes:
> SUBSYSTEM=="firewire", ATTR{card}=="*", GROUP="fw_target"
> 
> Would this or something along these lines be desirable?

Err, no, because such an application would likely need to have access to
_all_ /dev/fw* anyway.
-- 
Stefan Richter
-=====-==-=- -==- -==-=
http://arcgraph.de/sr/




