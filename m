MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <4A7C7749.9080209@s5r6.in-berlin.de>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
	<4A7C7749.9080209@s5r6.in-berlin.de>
Date: Mon, 10 Aug 2009 16:08:34 -0700
Message-ID: <27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from 
	firewire-ohci?
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, dcm@acm.org

On Fri, Aug 7, 2009 at 11:49 AM, Stefan
Richter<stefanr@s5r6.in-berlin.de> wrote:
> David Moore wrote:
>> On Fri, 2009-08-07 at 16:05 +0200, Stefan Richter wrote:
>>> Anyhow. =A0We should find out whether there are real performance benefi=
ts
>>> of dual buffer mode (when it works). =A0Depending on the outcome, we
>>> should remove dual buffer IR from firewire-ohci.
>>
>> IIRC, the purpose of dual buffer was never performance improvements. =A0=
It
>> was helpful because it allowed you to strip header from payload without
>> needing to know the size of packets in advance.
>
> Right, I keep forgetting that.
>
>> packet-per-buffer allows you to split the packets, but you need to know
>> their exact size in advance in order for the resulting payloads to be
>> put in contiguous memory.
>>
>> buffer-fill allows contiguous memory without knowing the packet sizes,
>> but does not allow splitting of headers.
>>
>> That said, I know of no application that actually needs packet splitting
>> and doesn't already know the packet sizes in advance. =A0IIDC cameras, f=
or
>> example, have fixed packet sizes.
>
> I am not sure about the whole range of IEC 61883 based stream formats.
> I was under the impression that DV and MPEG2-TS are fixed size though.
> And the FFADO folks would rather use multi-channel IR (special case of
> buffer-fill), i.e. audio on juju will add a new DMA mode to
> firewire-ohci eventually.

IEC 61883 streams are variable size. They tend to waver between 2
sizes due to the empty packets (which still have CIP header), but not
necessarily.

--=20
+-DRD-+



