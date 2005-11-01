Message-ID: <4367E55A.4050605@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FWmem device
References: <1130793413.5990.3.camel@localhost.localdomain>	 <43669CF8.6000000@s5r6.in-berlin.de> <1130800377.6513.7.camel@localhost.localdomain>
In-Reply-To: <1130800377.6513.7.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  1 14:03:43 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: d-fence@swing.be

Christophe Monniez wrote:
> The idea is the get access to the whole memory of a remote computer
> trough the firewire cable.

This can of course be done with a simple userspace tool. OTOH a kernel 
driver with block device file as interface would be more comfortable 
since it could provide random access without having to fetch the whole 
memory first.

> It's a OHCI specification I think.

http://www.intel.com/technology/1394/download/ohci_11.pdf
-- 
Stefan Richter
-=====-=-=-= =-== ----=
http://arcgraph.de/sr/



