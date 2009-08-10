MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <1249656488.3886.36.camel@localhost.localdomain>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
Date: Mon, 10 Aug 2009 11:32:14 -0400
Message-ID: <59ad55d30908100832o235765et3442fdb152cffd85@mail.gmail.com>
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from 
	firewire-ohci?
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Fri, Aug 7, 2009 at 10:48 AM, David Moore<dcm@mit.edu> wrote:
> On Fri, 2009-08-07 at 16:05 +0200, Stefan Richter wrote:
>> Anyhow. =C2=A0We should find out whether there are real performance bene=
fits
>> of dual buffer mode (when it works). =C2=A0Depending on the outcome, we
>> should remove dual buffer IR from firewire-ohci.
>
> IIRC, the purpose of dual buffer was never performance improvements. =C2=
=A0It
> was helpful because it allowed you to strip header from payload without
> needing to know the size of packets in advance.

But that allows a big performance improvement - assembling the
streaming payload directly from DMA.  In many streaming cases the
payload size is inherently unpredictable, for eample, you may be
streaming from a devices not clocked from the ieee1394 bus and then
there's no knowing when that device have to send an empty or smaller
packet to adjust to the ieee1394 clock domain.  That doesn't happen
for libdc1394, but the streaming protocols described by iec61883 work
that way.  This means that you can't set up preprogrammed
packet-per-buffer descriptors to split headers and payload, only
dual-buffere works here.

Except apparently it doesn't work.  And even when it works as
described in the spec, it has a number of nasty special cases that
makes it hard to work with.  So I wouldn't object to phase it out, but
when it works it does let you do zero copying iso receive, which none
of the other receive modes do.

cheers,
Kristian



