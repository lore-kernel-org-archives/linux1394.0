Message-ID: <4389B995.3050209@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <43879E4F.1040109@s5r6.in-berlin.de> <20051127052836.GD20781@conscoop.ottawa.on.ca> <4389B72A.2040804@s5r6.in-berlin.de>
In-Reply-To: <4389B72A.2040804@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 05:52:19 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> users/ admins should to be aware that 
> device files of nodes with different subunits inherit permissions of 
> their least protected subunit. Of course there are not many 
> multi-protocol devices, except PCs. I.e. if you ran an AV/C unit on a 
> remote PC (or on the local PC), the local Linux PC would grant liberal 
> access to it.

An alternative, more secure policy would be to apply the permissions 
according to the most protected subunit.

> How are permissions handled during the time after a bus reset until unit 
> capabilities are known?

A related issue are subunits whose type is unknown to the udev helper.
-- 
Stefan Richter
-=====-=-=-= =-== ==-==
http://arcgraph.de/sr/



