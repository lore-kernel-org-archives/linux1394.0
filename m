Message-ID: <3DBD37A2.7040309@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus> <m3k7k3d1fk.fsf@localhost.localdomain> <20021027164434.B19576@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 05:13:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> MPEG-2 TS streams need the entire cycle number mod 8000 for
> timestamps... (though maybe they just use the low-order bits, I'm not
> sure)

To be exact (just for clarification): The timestamps im MPEG-2 TS are 
stored in the source packet header (not the CIP header) and consist of 
the lower 25 bits of the cycle time. That is the complete cycle offset 
and cycle count, but no part of the second count.

Manfred




