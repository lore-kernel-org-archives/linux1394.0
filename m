From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Jackit-devel] alsa pcm_jack plugin
Message-ID: <20030227191455.B25793@morpheus>
References: <20030227183332.A25698@morpheus> <NDBBLGIKBJENLAMOLFHGGEAKBJAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGEAKBJAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Thu, Feb 27, 2003 at 04:01:01PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 16:16:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
>    What I'd like to do is stream real-time audio from 'Master' PC over to a
> 'Slave' PC using AMDTP, process it on the 'Slave' PC, using Jack
> applications, and then stream it back from the Slave to the Master over
> 1394.
> 
>    What roadblocks do you see to using the current 1394 trunk to do this?

You *may* be able to get this working with the current amdtp.o kernel
driver, I'm not sure of its capabilities.

Here is my to-do list:

1. back-port rawiso to kernel 2.4
2. put IEC 61883 transport protocols (including AMDTP) into libiec61883

In addition I or someone else will need to write whatever code is
necessary to get Jack talking with AMDTP. I think this will take the
form of a Jack "plug-in" that links to libiec61883 and uses it as an
audio I/O port.

Unfortunately I can't give you a time frame on this due to my other
commitments.

Any verion of GCC should be OK (I'm planning to make libiec61883 plain
C, not C++, to avoid the ABI issues). Once I get rawiso back-ported to
kernel 2.4 then any 2.4 or 2.5 kernel will work. (however you'll need
to get the ieee1394 drivers from our SVN repository until they end up
in a mainstream Linus kernel release, which may take a while).

Regards,
Dan



