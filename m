From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Simple keyboard send app is looping...
Message-ID: <NDBBLGIKBJENLAMOLFHGKELFBAAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030122005825.A2439@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 11:13:05 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net


> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Some notes to remember:
>
> For the blocking API, you must pass NULL instead of a function pointer
> as the handler for raw1394_iso_xmit_init(). Also, pass 0 as the value
> for prebuffer_packets to raw1394_iso_xmit_start(); this instructs
> raw1394 to start transmitting as soon as the first packet is
> queued. (in streaming mode we usually pass a value greater than zero,
> or the default of -1, which will delay the transmitter start until
> after many packets have already been queued in the transmission
> buffer. This helps to avoid buffer underflows early in transmission)
>
Dan,
   I've been watching these threads over the last few days with great
interest. Even though I am not a programmer, this all fits into an audio
area that I would like to try to make work across 1394.

   In the streaming case, assume that I must have the lowest latency
possibly. My goal being that I must get the data to the other machine in as
close to real-time as possible. How do I start the transmit operation?
Should I use a value of 1 for prebuffer packets?

Thanks,
Mark




