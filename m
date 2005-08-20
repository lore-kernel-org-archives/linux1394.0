From: Dan Dennedy <dan@dennedy.org>
Subject: Re: 169time HDVR
References: <430676C0.6070402@431hol.org>
In-Reply-To: <430676C0.6070402@431hol.org>
MIME-Version: 1.0
Message-Id: <200508201332.59940.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 20 10:35:07 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Keith Pickens <linux1394-keith-253@431hol.org>

The 169time.com HDVR is my only MPEG2-TS device that I have for testing the 
mpeg-2 portions of libiec61883 during its development. So, it works for me 
rather well. However, it only works on stable ATSC channels because the 
DirecTV streams are not compliant (hence their other product) and analog 
channels are not available. After you plug it in, first figure out the node 
id by running examples/plugreport and look for the node # with GUID beginning 
0x313639. That number is passed to the other commands. If the node ID is 0, 
then, run:

$ examples/plugctl -n 0 oPCR[0].n_p2p_connections=1
(green light on the power button of my RCA DTC-100 starts flashing)
$ examples/test-mpeg2 -r 0 test.ts

The reason that the latter command alone does not work is because the HDVR 
fully does not comply with the spec. It indicates a broadcast connection 
established by default; however, it is not actually trannsmitting on the 
broadcast channel! Instead, HDVR requires a point-to-point connection to 
transmit. Furthermore, the broadcast connection indicator causes other nodes 
complying with the spec (Linux) to assume it can only overlay the connection 
and not establish a new point-to-point connection!

On Friday 19 August 2005 08:18 pm, Keith Pickens wrote:
> Hello,
>
> I have been trying without success to read the data stream from a 169time
> HDVR board. This is a Firewire interface that 169time.com retrofits to HDTV
> receivers to allow recording.  There are several references in the archives
> from 2-4 years ago about this being done successfully.  After many hours
> with the current libiec61883/libraw1394 based code I have had no luck.
>
> Does anyone have a 169time HDVR working with the current code base?  If you
> do, any insights or hints would be greatly appreciated.
>



