Message-ID: <3E2F00BD.9030801@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Simple keyboard send app is looping...
References: <NDBBLGIKBJENLAMOLFHGKELFBAAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 12:37:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Mark Knecht wrote:
> 
> 
>  > -----Original Message-----
>  > From: linux1394-devel-admin@lists.sourceforge.net
>  > [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
>  > Maas
>  > Some notes to remember:
>  >
>  > For the blocking API, you must pass NULL instead of a function pointer
>  > as the handler for raw1394_iso_xmit_init(). Also, pass 0 as the value
>  > for prebuffer_packets to raw1394_iso_xmit_start(); this instructs
>  > raw1394 to start transmitting as soon as the first packet is
>  > queued. (in streaming mode we usually pass a value greater than zero,
>  > or the default of -1, which will delay the transmitter start until
>  > after many packets have already been queued in the transmission
>  > buffer. This helps to avoid buffer underflows early in transmission)
>  >
> Dan,
>    I've been watching these threads over the last few days with great
> interest. Even though I am not a programmer, this all fits into an audio
> area that I would like to try to make work across 1394.
> 
>    In the streaming case, assume that I must have the lowest latency
> possibly. My goal being that I must get the data to the other machine in as
> close to real-time as possible. How do I start the transmit operation?
> Should I use a value of 1 for prebuffer packets?

It depends on what exactly you mean. The latency of queing packets 
to/from the firewire layer is variable, and you can tune parameters to 
try and change how often you respond to the ability to read/write. But 
as for the data xmitted, it will xmit in real time, according the isoc 
clock rate. This was hard for me to get my head around. We use it for 
some real time data streams, and it was tough for me to remember that 
"hey, it doesn't matter how bad the latencies are in putting the data 
together, I'm gauranteed it will leave this box at a fixed rate."

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




