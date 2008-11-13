Message-ID: <491C6A77.7080603@s5r6.in-berlin.de>
Date: Thu, 13 Nov 2008 18:57:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Socket Like APIs for 1394
References: <ae699bf70811130321l71dd834cs9101c5176eda8000@mail.gmail.com>
	<20081113154123.8736.qmail@stuge.se>
In-Reply-To: <20081113154123.8736.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Vikas Garg wrote:
>> Could you please suggest how to establish multiple connections
>> between application running on two firewire nodes and if i want to
>> send data across these connections, how should i use the offset
>> addresses.
> 
> There is IP over 1394. Don't know how well it fits your task.

All of the various asynchronous "unicast" protocols (IPv4/v6 unicasts
over 1394, SBP-2, FCP, certainly PPDT = 1394.3 too but I don't actually
know PPDT) involve
  - one node providing one or more CSR address ranges,
  - the other node sending requests to these address ranges.
This may also go two ways, i.e. both nodes functioning as requester and
as responder.

In Linux, this can be implemented in userspace on top of libraw1394. The
library provides an obvious API to send requests, and a not quite as
obvious API to respond to incoming requests to registered CSR address
ranges.

FCP is a little bit special as it uses fixed known CSR locations which
are shared between multiple drivers (userspace drivers and possibly
kernelspace drivers) on the same host.

IP over 1394 and SBP-2 use address ranges which can be dynamically
allocated and which are then announced to the bus by means of unit
directory entries in the configuration ROM and (in case of SBP-2) by
further protocol traffic between the respective nodes.
-- 
Stefan Richter
-=====-==--- =-== -==-=
http://arcgraph.de/sr/



