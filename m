Message-ID: <4A9B9054.1060803@s5r6.in-berlin.de>
Date: Mon, 31 Aug 2009 10:56:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Usage of host Firewire addresses
References: <F46643AC387B849CF1C3D107@[10.170.7.6]>
	<4A9A6E15.8070701@s5r6.in-berlin.de>
In-Reply-To: <4A9A6E15.8070701@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Kenneth Porter wrote:
>> (I can see now how to have it listen on only one address, but how do 
>> other applications negotiate for host addresses?)
[...]
>   - FCP uses two registers on each node at known fixed addresses.  FCP 
> provides schemes to share these registers between units and applications.
> 
>   - IIDC cameras announce the base address of there registers in their 
> config ROM.  IIDC controllers don't have registers because the protocol 
> doesn't need any.
> 
>   - SBP-2 targets announce the base address of a management register in 
> their config ROM.  Further addresses at the target, at the initiator, 
> and potentially at third nodes, are subsequently announced in respective 
> SBP-2 management requests.

Another example is IP over 1394 (RFC 2734 and RFC 3146).  IP broadcast 
datagrams are transported as asynchronous streams and are addressed to 
channel 31.  IP multicast datagrams are async streams too and addressed 
to channel 31 or a negotiated channel.  IP unicast datagrams are 
transported by write transactions to a register at the peer, the unicast 
FIFO.  The address of the unicast FIFO is announced via 1394-ARP which 
are broadcast.  IOW,

   - IP-over-1394 nodes announce the address of their register for IP 
unicast reception by means of an asynchronous stream packet, which in 
turn is addressed to a known fixed channel number.

1394-ARP also provides the means for receivers of IP datagrams to map 
from source node ID to sender unique ID (a.k.a. GUID a.k.a. EUI-64) to 
sender IP address.
-- 
Stefan Richter
-=====-==--= =--- =====
http://arcgraph.de/sr/



