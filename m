Subject: Re: Packet per buffer mode
From: Mathew Spencer <mxs@adv.sonybpe.com>
In-Reply-To: <20030115104811.A16468@morpheus>
References: <1042115885.1750.10.camel@jeckle>
	 <20030115104811.A16468@morpheus>
Message-Id: <1042813285.24328.8.camel@jeckle>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 17 06:12:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi All,

Just a quick update on my progress with eth1394 compatibility with
Windows.  I now have the ARP request/response working fine (Thanks to
the guys who implemented dv1394 for the core of that code).  And the
block write/receive is now working fine for IP packets.

This means that I can now connect my VIAO laptop to an embedded linux
platform with the 1394 stack and a Samba server and get full access to
the file system.

I will clean up the code at the start of next week and then publish the
code to the community (I cant do it today because were going through an
office move and my PC is just about to be taken away from me!)

I have not had time to implement the Multicast functionality yet, but
that will come soon (it is a requirement of my current project).

One question, who would I send the code to?

Once again I would like to extend my thanks to all the guys out there
who have done such a good job in creating a sound foundation for 1394
development.

One quick note to Dan, I have not had time yet to look at your packet
per buffer code added to the trunk..  I will merge my code with the
correct ISO api at a later date when we have achieved the required level
of functionality.

Regards,

Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



