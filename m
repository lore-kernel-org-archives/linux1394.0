Message-ID: <403E0F27.5060705@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: 1394a acknowledge codes
References: <200402032252.i13MqFI4018280@einhorn.in-berlin.de>
In-Reply-To: <200402032252.i13MqFI4018280@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 07:35:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> ieee1394.h only offers 1394-1995 ack codes. The three codes
> added by 1394a are missing. hpsb_packet_success() reports such
> codes misleadingly as invalid codes.

I just commited your patch with a small variation:
In case of ACK_TARDY, I think, hpsb_packet_success should return EAGAIN, 
because retry makes sense (although we should wait a bit before). 1394a 
says:
"The node could not accept the packet because the link and higher layers 
are in a suspended state; the destination node shall restore full 
functionality to the link and transaction layers and may accept the 
packet on a retransmission in a subsequent fairness interval."

Manfred




