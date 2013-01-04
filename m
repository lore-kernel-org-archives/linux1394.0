MIME-Version: 1.0
Sender: amluto@gmail.com
In-Reply-To: <f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
References: <CAObL_7Fc86hUqonJY5ou9tn41Wv9YYayUZVCk+H48PNFsaU3jg@mail.gmail.com>
	<f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
Date: Fri, 4 Jan 2013 06:49:58 -0800
Message-ID: <CAObL_7HHS9hGQiGX9fW+01T=jdqcH52RYYg9Z-DOvA8RriiRpQ@mail.gmail.com>
Subject: Re: Is physical dma going away?
From: Andrew Lutomirski <luto@mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 4, 2013 12:53 AM, "Clemens Ladisch" <clemens@ladisch.de> wrote:
>
> Andrew Lutomirski wrote:
> >Are there any plans to make SBP-2 work without physical DMA
>
> Yes (without any definite time frame).
>
> > and to then disable physical DMA completely?
>
> Not by default; it's too useful an optimization.

I looked at the spec, and it's rather impenetrable to me.  If
PhysicalUpperBound is set to zero, then physical requests hit the AR DMA
engine, which looks at context programs, and I don't really understand what
happens next.  Can these context programs be used to emulate physical DNA
while restricting the allowable memory ranges to actual mapped DMA buffers?

--Andy

>
> But we should think about in what circumstances physical DMA can be
> enabled safely. It is ultimately impossible to differentiate between
> real storage devices and attack devices (because a full SBP
> implementation could be added), but if we assume that the user would not
> choose to access the device, and that no automatic indexer tries the
> same, and that the attacker has no
> login (possibly left open) on the
> machine, it might be possible to enable DMA only after some amount
> of data has been transferred successfully.
>
>
> Regards,
> Clemens
>



