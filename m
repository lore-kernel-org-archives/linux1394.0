Message-ID: <59ad55d30705301743t79259672yb5ffcce3e92df747@mail.gmail.com>
Date: Wed, 30 May 2007 20:43:37 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
In-Reply-To: <465DFE4A.3080508@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>
	<20070530201830.GE4641@redhat.com>
	<tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>
	<465DFE4A.3080508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 5/30/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> I wrote:
> > Jay Fenlason wrote:
> >> Wouldn't it be better to ditch the bitfields completely in favor of
> >> u8s?  When we use bitfields, we're doomed as soon as we encounter a
> >> compiler that allocates starting at the other end of a word.
> [...]
> >  struct fw_cdev_iso_packet {
> >       __u16 payload_length;   /* Length of indirect payload. */
> > -     __u32 interrupt : 1;    /* Generate interrupt on this packet */
> > -     __u32 skip : 1;         /* Set to not send packet at all. */
> > -     __u32 tag : 2;
> > -     __u32 sy : 4;
> > -     __u32 header_length : 8;        /* Length of immediate header. */
> > +     __u8 interrupt;         /* 1 bit.  Generate interrupt on this packet. */
> > +     __u8 skip;              /* 1 bit.  Set to not send packet at all. */
> > +     __u8 tag;               /* 2 bits. */
> > +     __u8 sy;                /* 4 bits. */
> > +     __u8 header_length;     /* Length of immediate header. */
> >       __u32 header[0];
> >  };
>
> One question remains:  Are compilers free to choose where to put the
> necessary padding byte?  If yes, we need to insert an explicit __u8
> reserved; before or after the five __u8 members.

I have a patch that I haven't tested yet, but it just replaces the
bitfield with a single __u32:

  struct fw_cdev_iso_packet {
    __u32 control;
    __u32 header[0]
};

The patch above uses 5 bytes for the header, which isn't nice.  My
opinion is that if we can't use bitfields, we might as well just suck
it up and fall back to shifting and masking.  Which also lets us lay
out the bits to be binary compatible with the old bitfield on
realistically any platform.

I don't have the patch here, but I'll send it out tomorrow.

Kristian



