Message-Id: <200402262134.i1QLYTK0004977@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394a acknowledge codes
In-Reply-To: <403E5B1C.2010201@ict.tuwien.ac.at>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 13:45:03 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: weihs@ict.tuwien.ac.at

On 26 Feb, Manfred Weihs wrote:
> Stefan Richter wrote:
>> retry policy on ack_busy_{xAB} [...] I suppose this
>> is not implemented in OHCI hardware and PCILynx hardware, as it
>> is task of the transaction layer, not the link layer. [...]
> 
> No, this retry protocol is done by hardware (AFAIK). Hardware does some 
> reties according to the retry protocol specified in IEEE 1394. I am not 
> sure, how often it retries, but after a few fails, it will return 
> ack_busy_{xAB}.

Hmm, the OHCI 1.1 spec says:
"3.3.4 Retries
"For asynchronous receive, the Host Controller should support
dual-phase retry for packets that are busied.
"For asynchronous transmit, Host Controller implementations shall
support the single-phase retry protocol and may optionally
support the dual-phase retry protocol. The implemented retry
mechanism shall be managed by hardware and invisible to software.
Refer to section 7.6 and table 7-12 for details."

(Well, the referenced section and table look wrong; at least I do
not understand them...)

So at least the single-phase protocol is indeed implemented in
silicon. What about OHCI 1.0, PCILynx, dual-phase retry...?
Evidently, dual-phase retry might remain unhandled by both
hardware and software, so a log message might be worth a thought.
-- 
Stefan Richter
-=====-=-=-- --=- ==-=-
http://arcgraph.de/sr/




