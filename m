Date: Tue, 21 Dec 2010 14:28:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: General firewire questions
Message-ID: <20101221142828.344baba7@stein>
In-Reply-To: <22B82470181E99469D89E85B3A603F341F9B19@INSPIROSBS01.inspiro.local>
References: <22B82470181E99469D89E85B3A603F341F9B19@INSPIROSBS01.inspiro.local>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ruud Beukema <Ruud.Beukema@inspiro.nl>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 21 Ruud Beukema wrote:
> I am new to this forum and I have some firewire-questions to which I
> couldn't find an answer in the mailing-list archives (partly because
> I can't find a search function other than the general sourceforge
> search function).

There are other list archives which have a search function or are
indexed by web search engines.
https://ieee1394.wiki.kernel.org/index.php/Contact#Mailing_list_archives
But you probably won't find anything about an issue like yours there.

> I recently started development of a Link Layer in
> firmware (FPGA). The goal for the FPGA is to become root of a
> firewire tree that has only one other node than the FPGA, namely a
> firewire camera. What I have achieved is that I am able to force a
> bus reset and become root of the bus. I can also access and configure
> the remote (camera) PHY registers. The camera's Self-ID reflects an
> active Link Layer. Now the problem I have is when I start sending
> asynchronous quadlet read or write requests to the camera, I get an
> ACK_PENDING back from the camera, but no response is sent back by the
> camera after that.

Did you confirm with a bus analyzer or packet sniffer that there is no
response subaction on the bus?  (A PCILynx card + Linux' driver "nosy"
can be used as packet sniffer for such purposes.)

If so, maybe the camera's transaction layer is somehow tied to cycle
start reception and is unresponsive without that.  Or its firmware
expects configuration ROM read requests before control register
accesses.  In either case, the camera would not be quite spec compliant.

Or you simply have a mistake in [ bus ID | phy ID | offset ] or other
fields of your read/write requests.  In that case, the camera should
send something else than ack_pending or it should send ack_pending plus
a response that indicates an error condition though, depending on what
went wrong.  But a firmware might get it wrong.

Also make sure that the self ID packet of the FPGA node is well-formed.

Otherwise, you might have an issue with the phy--link interface of your
FPGA or with the link layer's asynchronous response reception I/O.

> What I've been asking myself is: do I have to do more (e.g.
> configuration of some kind) with the camera after I force a bus
> reset? I now just collect the 2 Self-ID's (my own and the one of the
> camera) and check if the camera's link is active. I then start
> asynchronous transmission, so no isochronous cycles are started yet.
> I can't seem to find anything useful on this in the ieee1394
> specifications.

There is nothing more that you should have to do in terms of bus
management and self identification.  Most (but, so I heard, not all)
popular IEEE 1394 bus manager implementations immediately enable cycle
start transmission on the cycle master node, but this is not necessary
for asynchronous traffic (at least not per the specifications).
-- 
Stefan Richter
-=====-==-=- ==-- =-=-=
http://arcgraph.de/sr/



