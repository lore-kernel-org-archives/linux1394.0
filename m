From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: MCAP and iso contexts
Message-ID: <20030716144422.A28428@morpheus>
References: <20030716081638.25698.qmail@webmail10.rediffmail.com> <26591.1058346830@www68.gmx.net> <1058373093.9635.46.camel@stevek.acms.com> <20030716134103.A28181@morpheus> <1058379466.10240.24.camel@stevek.acms.com>
Mime-Version: 1.0
In-Reply-To: <1058379466.10240.24.camel@stevek.acms.com>; from kinnebergsteve@acmsystems.com on Wed, Jul 16, 2003 at 11:17:47AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 11:46:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: a.neundorf-work@gmx.net, Ramanathan Ramakrishnan <asm2raja@rediffmail.com>, linux1394-devel@lists.sourceforge.net

> A question I have, is if eth1394 uses a boat load of little buffers
> to make buffer-fill mode work, won't the memory used by the buffer
> descriptors be greater than the sum of the buffers themselves if the
> buffers are small enough?  Also, is there a limit to the number of
> buffer descritors OHCI can handle?

The buffer descriptors are a software thing; the driver just uses them
for bookkeeping. Currently there is a fixed-size ringbuffer of buffer
descriptors. This makes sense for streaming applications, but as you
point out, it is probably not ideal for low-bandwidth,
infrequent-packet applications. I could allocate buffer descriptors on
demand instead; this would solve the problem.

I'd make on-demand allocation an option, since a fixed-size ringbuffer
is clearly superior for high-bandwidth streaming applications. Also, I
am a little concerned about throttling - I don't want to have a
denial-of-service attack where you exhaust all kernel memory by
sending lots of little packets. Would it be OK to have on-demand
allocation, but with a maximum number of descriptors pending at one
time?

Regards,
Dan



